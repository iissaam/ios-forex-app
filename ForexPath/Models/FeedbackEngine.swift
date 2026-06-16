import Foundation

/// Result of grading a practice attempt.
struct Feedback {
    let accuracy: Int          // 0...100 overall
    let zoneScore: Int         // 0...100 how well the zone matched
    let biasCorrect: Bool
    let positives: [String]    // what the user did right
    let mistakes: [String]     // what went wrong
    let corrections: [String]  // how to fix it
    let modelAnswer: String
    var rr: Double? = nil      // planned risk-to-reward, if SL/TP were placed

    var grade: String {
        switch accuracy {
        case 85...100: return "Excellent"
        case 65..<85:  return "Good"
        case 40..<65:  return "Needs work"
        default:        return "Off track"
        }
    }
}

/// Compares a user's drawn zone + chosen bias to a scenario's correct answer
/// and produces specific, corrective feedback.
enum FeedbackEngine {

    static func evaluate(scenario: PracticeScenario,
                         userZone: PriceZone?,
                         userBias: Bias?,
                         entry: Double? = nil,
                         stop: Double? = nil,
                         target: Double? = nil) -> Feedback {

        var positives: [String] = []
        var mistakes: [String] = []
        var corrections: [String] = []

        let correct = scenario.correctZone

        // MARK: Discipline drills (no zone required) — grade on bias only.
        if !scenario.requiresZone {
            let biasOK = (userBias == scenario.correctBias)
            if let bias = userBias {
                if biasOK {
                    positives.append("Correct call: \(bias.rawValue). Recognising when NOT to trade is a real skill.")
                } else if bias == .noTrade {
                    positives.append("You stood aside — usually wise — but there actually was a valid \(scenario.correctBias.rawValue) read here.")
                } else {
                    mistakes.append("You chose \(bias.rawValue), but the disciplined answer here is \(scenario.correctBias.rawValue).")
                    corrections.append(biasReason(for: scenario))
                }
            } else {
                mistakes.append("You didn't choose a bias.")
            }
            return Feedback(accuracy: biasOK ? 100 : 0,
                            zoneScore: biasOK ? 100 : 0,
                            biasCorrect: biasOK,
                            positives: positives,
                            mistakes: mistakes,
                            corrections: corrections,
                            modelAnswer: scenario.modelAnswer)
        }

        // MARK: Zone scoring
        var zoneScore = 0
        if let user = userZone {
            let priceIoU = iou(user.priceLow, user.priceHigh, correct.priceLow, correct.priceHigh)
            let indexIoU = iou(Double(user.startIndex), Double(user.endIndex),
                               Double(correct.startIndex), Double(correct.endIndex))
            zoneScore = Int((0.7 * priceIoU + 0.3 * indexIoU) * 100)

            if zoneScore >= 60 {
                positives.append("You located the \(scenario.zoneLabel) accurately (around \(fmt(correct.priceLow))–\(fmt(correct.priceHigh))).")
            } else if zoneScore >= 35 {
                mistakes.append("Your zone is close but not centered on the \(scenario.zoneLabel).")
            } else {
                mistakes.append("Your zone doesn't align with the \(scenario.zoneLabel).")
            }

            // Directional price hints
            if user.midPrice > correct.priceHigh {
                let pips = pipDiff(user.midPrice, correct.midPrice, pair: scenario.pair)
                mistakes.append("Your box sits too HIGH (about \(pips) pips above where it should be).")
                corrections.append("Drag the box down to roughly \(fmt(correct.priceLow))–\(fmt(correct.priceHigh)).")
            } else if user.midPrice < correct.priceLow {
                let pips = pipDiff(user.midPrice, correct.midPrice, pair: scenario.pair)
                mistakes.append("Your box sits too LOW (about \(pips) pips below where it should be).")
                corrections.append("Drag the box up to roughly \(fmt(correct.priceLow))–\(fmt(correct.priceHigh)).")
            }

            // Zone height hint
            let userHeight = user.priceHigh - user.priceLow
            let correctHeight = max(correct.priceHigh - correct.priceLow, 0.00001)
            if userHeight > correctHeight * 2.2 {
                mistakes.append("Your zone is too TALL — a vague, oversized box. Tight zones give tight stops.")
                corrections.append("Shrink the box to the candle bodies/wicks of the actual zone (~\(pipsTall(correctHeight, pair: scenario.pair)) pips tall).")
            }

            // Time/location hint
            let indexCenterUser = Double(user.startIndex + user.endIndex) / 2
            let indexCenterCorrect = correct.midIndex
            if abs(indexCenterUser - indexCenterCorrect) > 4 {
                let side = indexCenterUser < indexCenterCorrect ? "earlier (too far left)" : "later (too far right)"
                mistakes.append("Your box is on the wrong candles — \(side).")
                corrections.append("The zone forms around candles \(correct.startIndex)–\(correct.endIndex).")
            }

            if zoneScore >= 60 && mistakes.isEmpty {
                positives.append("Tight, well-placed box — exactly the kind of zone you want to trade from.")
            }
        } else {
            mistakes.append("You didn't draw a zone. Drag on the chart to mark the area.")
            corrections.append("The \(scenario.zoneLabel) is around \(fmt(correct.priceLow))–\(fmt(correct.priceHigh)) (candles \(correct.startIndex)–\(correct.endIndex)).")
        }

        // MARK: Bias scoring
        let biasCorrect = (userBias == scenario.correctBias)
        if let bias = userBias {
            if biasCorrect {
                positives.append("Correct bias: \(bias.rawValue). You're trading with the read, not against it.")
            } else {
                mistakes.append("Wrong bias: you chose \(bias.rawValue), but the higher-probability bias here is \(scenario.correctBias.rawValue).")
                corrections.append(biasReason(for: scenario))
            }
        } else {
            mistakes.append("You didn't choose a bias.")
            corrections.append("The correct bias here is \(scenario.correctBias.rawValue). \(biasReason(for: scenario))")
        }

        // MARK: Risk-to-reward (if the user planned SL/TP)
        var rrValue: Double? = nil
        if let e = entry, let s = stop, let t = target {
            let risk = abs(e - s)
            if risk > 0 {
                let rr = abs(t - e) / risk
                rrValue = rr
                let sideOK: Bool
                switch scenario.correctBias {
                case .long:  sideOK = (s < e && t > e)
                case .short: sideOK = (s > e && t < e)
                case .noTrade: sideOK = true
                }
                if !sideOK {
                    mistakes.append("Your stop and target are on the wrong side for a \(scenario.correctBias.rawValue) trade.")
                    corrections.append(scenario.correctBias == .long
                        ? "For a long: stop goes BELOW entry, target ABOVE."
                        : "For a short: stop goes ABOVE entry, target BELOW.")
                } else if rr >= 2 {
                    positives.append(String(format: "Strong risk-to-reward (1:%.1f) — reward is at least double your risk.", rr))
                } else if rr >= 1 {
                    corrections.append(String(format: "Your R:R is only 1:%.1f. Aim for 1:2+ — extend the target or tighten the stop.", rr))
                } else {
                    mistakes.append(String(format: "Your R:R is 1:%.1f — reward is smaller than risk. Skip trades like this.", rr))
                }
            }
        }

        // MARK: Overall accuracy
        let accuracy = Int((0.6 * Double(zoneScore) + 0.4 * (biasCorrect ? 100 : 0)).rounded())

        return Feedback(accuracy: accuracy,
                        zoneScore: zoneScore,
                        biasCorrect: biasCorrect,
                        positives: positives,
                        mistakes: mistakes,
                        corrections: corrections,
                        modelAnswer: scenario.modelAnswer,
                        rr: rrValue)
    }

    // MARK: - Helpers

    /// 1D intersection-over-union of two ranges.
    private static func iou(_ aLow: Double, _ aHigh: Double, _ bLow: Double, _ bHigh: Double) -> Double {
        let lo = max(aLow, bLow)
        let hi = min(aHigh, bHigh)
        let inter = max(0, hi - lo)
        let union = (aHigh - aLow) + (bHigh - bLow) - inter
        guard union > 0 else { return 0 }
        return inter / union
    }

    private static func pipFactor(for pair: String) -> Double {
        pair.uppercased().contains("JPY") ? 100.0 : 10000.0
    }

    private static func pipDiff(_ a: Double, _ b: Double, pair: String) -> Int {
        Int((abs(a - b) * pipFactor(for: pair)).rounded())
    }

    private static func pipsTall(_ height: Double, pair: String) -> Int {
        Int((height * pipFactor(for: pair)).rounded())
    }

    private static func fmt(_ v: Double) -> String {
        String(format: "%.4f", v)
    }

    private static func biasReason(for scenario: PracticeScenario) -> String {
        switch scenario.correctBias {
        case .long:
            return "Structure / the zone favors buyers — you look for longs from the zone, with a stop just below it."
        case .short:
            return "Structure / the zone favors sellers — you look for shorts from the zone, with a stop just above it."
        case .noTrade:
            return "There isn't a clean setup here — the disciplined choice is to stand aside."
        }
    }
}
