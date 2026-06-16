import Foundation

/// One trade recorded while back- or forward-testing a strategy. The result is
/// stored as an R-MULTIPLE — profit/loss measured in units of risk. A full stop
/// loss is -1R; a 1:2 winner is +2R; a scratch is ~0R. Recording in R makes the
/// log account-size-independent and feeds straight into expectancy.
struct BacktestTrade: Identifiable, Codable {
    var id = UUID()
    var date: Date = Date()
    var direction: TradeDirection = .long
    var rMultiple: Double = 2.0
    var note: String = ""

    var outcome: TradeOutcome {
        if rMultiple > 0.0001 { return .win }
        if rMultiple < -0.0001 { return .loss }
        return .breakeven
    }
}

/// Computed performance metrics for a set of backtest trades.
struct BacktestStats {
    var count = 0
    var winRate = 0
    var avgWinR = 0.0
    var avgLossR = 0.0       // negative
    var expectancyR = 0.0    // average R per trade
    var profitFactor = 0.0   // gross win / gross loss
    var maxDrawdownR = 0.0
    var totalR = 0.0
    /// Cumulative-R equity curve, oldest→newest (starts at 0).
    var equityCurve: [Double] = [0]

    static func compute(_ trades: [BacktestTrade]) -> BacktestStats {
        var s = BacktestStats()
        guard !trades.isEmpty else { return s }
        let sorted = trades.sorted { $0.date < $1.date }
        let wins = sorted.filter { $0.rMultiple > 0 }
        let losses = sorted.filter { $0.rMultiple < 0 }
        let grossWin = wins.reduce(0) { $0 + $1.rMultiple }
        let grossLoss = abs(losses.reduce(0) { $0 + $1.rMultiple })

        s.count = sorted.count
        s.winRate = Int((Double(wins.count) / Double(sorted.count) * 100).rounded())
        s.avgWinR = wins.isEmpty ? 0 : grossWin / Double(wins.count)
        s.avgLossR = losses.isEmpty ? 0 : -grossLoss / Double(losses.count)
        s.totalR = sorted.reduce(0) { $0 + $1.rMultiple }
        s.expectancyR = s.totalR / Double(sorted.count)
        s.profitFactor = grossLoss > 0 ? grossWin / grossLoss : (grossWin > 0 ? .infinity : 0)

        var equity = 0.0, peak = 0.0, maxDD = 0.0
        var curve: [Double] = [0]
        for t in sorted {
            equity += t.rMultiple
            curve.append(equity)
            peak = max(peak, equity)
            maxDD = max(maxDD, peak - equity)
        }
        s.equityCurve = curve
        s.maxDrawdownR = maxDD
        return s
    }

    /// Plain-English verdict to guide the go/no-go decision (Chapter 6).
    var verdict: String {
        if count < 20 {
            return "Too few trades to judge. Log at least 30 (ideally 100+) for a meaningful sample."
        }
        if expectancyR > 0.1 {
            return String(format: "Positive expectancy so far (+%.2fR per trade). Keep testing toward 100+ to confirm it's real.", expectancyR)
        }
        if expectancyR >= -0.05 {
            return "Roughly break-even. After costs this likely loses — refine the rules before risking money."
        }
        return String(format: "Negative expectancy (%.2fR per trade). Do NOT trade this live — change the rules and re-test.", expectancyR)
    }
}
