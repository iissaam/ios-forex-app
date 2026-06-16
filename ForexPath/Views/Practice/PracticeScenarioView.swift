import SwiftUI

struct PracticeScenarioView: View {
    @EnvironmentObject var appState: AppState
    let scenario: PracticeScenario
    /// When set (session mode), the post-submit button advances instead of retrying.
    var onAdvance: ((Int) -> Void)? = nil

    @State private var userZone: PriceZone? = nil
    @State private var userBias: Bias? = nil
    @State private var showSolution = false

    // Trade planning (R:R)
    @State private var planTrade = false
    @State private var stopPrice: Double? = nil
    @State private var targetPrice: Double? = nil

    @State private var lastFeedback: Feedback? = nil
    @State private var lastAccuracy = 0
    @State private var showingFeedback = false

    private var priceMin: Double {
        scenario.minPrice - (scenario.maxPrice - scenario.minPrice) * 0.08
    }
    private var priceMax: Double {
        scenario.maxPrice + (scenario.maxPrice - scenario.minPrice) * 0.08
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                taskCard
                chart
                zoneHintRow
                biasPicker
                if showRRSection { tradePlanCard }
                actionButtons
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle(scenario.title)
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingFeedback) {
            if let fb = lastFeedback {
                FeedbackView(feedback: fb, scenario: scenario)
            }
        }
    }

    // MARK: - Sections

    private var taskCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Tag(text: scenario.concept)
                    Spacer()
                    Text("\(scenario.pair) · \(scenario.timeframe)")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Theme.textSecondary)
                }
                Text(scenario.task)
                    .font(.subheadline)
                    .foregroundStyle(Theme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var chart: some View {
        CandlestickChartView(
            candles: scenario.candles,
            priceMin: priceMin,
            priceMax: priceMax,
            userZone: $userZone,
            solutionZone: (showSolution && scenario.requiresZone) ? scenario.correctZone : nil,
            interactive: !showSolution,
            showLevels: planTrade,
            entryPrice: planTrade ? entryPrice : nil,
            stopPrice: $stopPrice,
            targetPrice: $targetPrice
        )
        .frame(height: 320)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Theme.cardBorder))
    }

    private var zoneHintRow: some View {
        HStack {
            Label(zoneHintText,
                  systemImage: userZone == nil ? "hand.draw" : "checkmark.circle.fill")
                .font(.caption)
                .foregroundStyle(userZone == nil ? Theme.textSecondary : Theme.bull)
            Spacer()
            if userZone != nil && !showSolution && !planTrade {
                Button("Clear") { userZone = nil }
                    .font(.caption.weight(.bold))
                    .foregroundStyle(Theme.bear)
            }
        }
    }

    private var biasPicker: some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                Text("Your bias")
                    .font(.subheadline.bold())
                    .foregroundStyle(Theme.textPrimary)
                HStack(spacing: 10) {
                    ForEach(Bias.allCases) { bias in biasButton(bias) }
                }
            }
        }
    }

    private var tradePlanCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                Toggle(isOn: Binding(
                    get: { planTrade },
                    set: { on in
                        planTrade = on
                        if on { initLevels() } else { stopPrice = nil; targetPrice = nil }
                    })) {
                    Label("Plan stop & target (R:R)", systemImage: "ruler")
                        .font(.subheadline.bold())
                        .foregroundStyle(Theme.textPrimary)
                }
                .tint(Theme.accent)
                .disabled(showSolution)

                if planTrade {
                    Text("Drag the red SL and green TP lines on the chart. Aim for at least 1:2 — that's your real edge.")
                        .font(.caption).foregroundStyle(Theme.textSecondary)
                    if let rr = liveRR {
                        Text(String(format: "Current R:R  1 : %.1f", rr))
                            .font(.subheadline.bold())
                            .foregroundStyle(rr >= 2 ? Theme.bull : Theme.gold)
                    }
                }
            }
        }
    }

    @ViewBuilder private var actionButtons: some View {
        if showSolution {
            if let onAdvance {
                Button {
                    onAdvance(lastAccuracy)
                } label: {
                    Label("Next Drill", systemImage: "arrow.right.circle.fill")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(Theme.accent).foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                Button { showingFeedback = true } label: {
                    Text("Review Feedback").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                }
            } else {
                Button { showingFeedback = true } label: {
                    Label("Review Feedback", systemImage: "text.badge.checkmark")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(Theme.card).foregroundStyle(Theme.textPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Theme.cardBorder))
                }
                Button { reset() } label: {
                    Text("Try Again")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(Theme.accent).foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }
        } else {
            Button { submit() } label: {
                Text("Submit Analysis")
                    .font(.subheadline.bold())
                    .frame(maxWidth: .infinity).padding(.vertical, 14)
                    .background(canSubmit ? Theme.accent : Color.gray.opacity(0.4))
                    .foregroundStyle(.black)
                    .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .disabled(!canSubmit)
        }
    }

    // MARK: - Derived

    private var canSubmit: Bool {
        let zoneOK = scenario.requiresZone ? (userZone != nil) : true
        return zoneOK && userBias != nil
    }

    private var showRRSection: Bool {
        scenario.requiresZone && userZone != nil && userBias != nil && userBias != .noTrade
    }

    private var entryPrice: Double? {
        guard let z = userZone, let b = userBias else { return nil }
        switch b {
        case .long: return z.priceHigh
        case .short: return z.priceLow
        case .noTrade: return z.midPrice
        }
    }

    private var liveRR: Double? {
        guard let e = entryPrice, let s = stopPrice, let t = targetPrice, abs(e - s) > 0 else { return nil }
        return abs(t - e) / abs(e - s)
    }

    private var zoneHintText: String {
        if planTrade { return "Drag the SL / TP lines to set your risk-to-reward" }
        if !scenario.requiresZone {
            return userZone == nil ? "Drawing a zone is optional here — read the chart first"
                                   : "Zone drawn — adjust by dragging again"
        }
        return userZone == nil ? "Drag on the chart to draw your zone"
                               : "Zone drawn — adjust by dragging again"
    }

    // MARK: - Actions

    private func biasButton(_ bias: Bias) -> some View {
        let selected = userBias == bias
        return Button {
            if !showSolution {
                userBias = bias
                if planTrade { initLevels() }
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: bias.icon)
                Text(bias.rawValue).font(.caption.weight(.bold))
            }
            .frame(maxWidth: .infinity).padding(.vertical, 12)
            .background(selected ? bias.color.opacity(0.25) : Theme.bg)
            .foregroundStyle(selected ? bias.color : Theme.textSecondary)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 10)
                .stroke(selected ? bias.color : Theme.cardBorder, lineWidth: 1.5))
        }
        .buttonStyle(.plain)
    }

    private func initLevels() {
        guard let z = userZone, let b = userBias, let e = entryPrice else { return }
        let span = priceMax - priceMin
        let buffer = span * 0.01
        func clamp(_ v: Double) -> Double { min(max(v, priceMin), priceMax) }
        switch b {
        case .long:
            let s = z.priceLow - buffer
            stopPrice = clamp(s)
            targetPrice = clamp(e + 2 * (e - s))
        case .short:
            let s = z.priceHigh + buffer
            stopPrice = clamp(s)
            targetPrice = clamp(e - 2 * (s - e))
        case .noTrade:
            stopPrice = clamp(e - span * 0.03)
            targetPrice = clamp(e + span * 0.06)
        }
    }

    private func submit() {
        let fb = FeedbackEngine.evaluate(
            scenario: scenario,
            userZone: userZone,
            userBias: userBias,
            entry: planTrade ? entryPrice : nil,
            stop: planTrade ? stopPrice : nil,
            target: planTrade ? targetPrice : nil
        )
        appState.recordPractice(scenarioID: scenario.id, accuracy: fb.accuracy)
        if fb.accuracy >= 65 { Haptics.success() } else { Haptics.error() }
        lastFeedback = fb
        lastAccuracy = fb.accuracy
        showSolution = true
        showingFeedback = true
    }

    private func reset() {
        userZone = nil
        userBias = nil
        showSolution = false
        planTrade = false
        stopPrice = nil
        targetPrice = nil
        lastFeedback = nil
    }
}

#Preview {
    NavigationStack {
        PracticeScenarioView(scenario: PracticeData.scenarios[2])
            .environmentObject(AppState())
    }
}
