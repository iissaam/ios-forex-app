import SwiftUI

/// Position-size calculator implementing the Chapter 7 rule:
/// lot size is derived from account, risk %, and stop distance — never guessed.
struct RiskCalculatorView: View {
    @State private var balance: Double = 1000
    @State private var riskPercent: Double = 1
    @State private var stopPips: Double = 20
    @State private var rrTarget: Double = 2

    // Approximation: ~$10 per pip per standard lot on USD-quoted pairs.
    private let pipValuePerStandardLot = 10.0

    private var riskAmount: Double { balance * riskPercent / 100 }
    private var standardLots: Double {
        guard stopPips > 0 else { return 0 }
        return riskAmount / (stopPips * pipValuePerStandardLot)
    }
    private var units: Double { standardLots * 100_000 }
    private var reward: Double { riskAmount * rrTarget }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Card {
                    VStack(alignment: .leading, spacing: 6) {
                        Label("Position-size calculator", systemImage: "function")
                            .font(.headline).foregroundStyle(Theme.textPrimary)
                        Text("Your stop distance decides your lot size — not the other way around. Keep risk fixed at ~1%.")
                            .font(.caption).foregroundStyle(Theme.textSecondary)
                    }
                }

                Card {
                    VStack(spacing: 18) {
                        numberField("Account balance", value: $balance, prefix: "$", step: 100)
                        sliderField("Risk per trade", value: $riskPercent,
                                    range: 0.25...3, step: 0.25, suffix: "%")
                        numberField("Stop-loss distance", value: $stopPips, suffix: "pips", step: 1)
                        sliderField("Target reward", value: $rrTarget,
                                    range: 1...5, step: 0.5, prefix: "1 : ")
                    }
                }

                // Results
                Card {
                    VStack(spacing: 14) {
                        resultRow("You risk", String(format: "$%.2f", riskAmount), Theme.bear)
                        Divider().overlay(Theme.cardBorder)
                        resultRow("Position size", String(format: "%.2f lots", standardLots), Theme.accent)
                        resultRow("≈ units", String(format: "%.0f", units), Theme.textSecondary)
                        Divider().overlay(Theme.cardBorder)
                        resultRow("Reward at 1:\(rrText)", String(format: "$%.2f", reward), Theme.bull)
                    }
                }

                Text("Pip value assumes ≈ $\(Int(pipValuePerStandardLot))/pip per standard lot (typical for USD-quoted pairs). Always confirm pip value for your specific pair and account currency.")
                    .font(.caption2)
                    .foregroundStyle(Theme.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle("Risk Calculator")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var rrText: String {
        rrTarget.truncatingRemainder(dividingBy: 1) == 0
            ? String(format: "%.0f", rrTarget) : String(format: "%.1f", rrTarget)
    }

    private func numberField(_ label: String, value: Binding<Double>,
                             prefix: String = "", suffix: String = "", step: Double) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label).font(.caption.weight(.semibold)).foregroundStyle(Theme.textSecondary)
            HStack {
                if !prefix.isEmpty { Text(prefix).foregroundStyle(Theme.textSecondary) }
                TextField("0", value: value, format: .number)
                    .keyboardType(.decimalPad)
                    .foregroundStyle(Theme.textPrimary)
                    .font(.title3.weight(.semibold))
                if !suffix.isEmpty { Text(suffix).font(.caption).foregroundStyle(Theme.textSecondary) }
                Spacer()
                Stepper("", value: value, in: 0...10_000_000, step: step).labelsHidden()
            }
            .padding(.horizontal, 12).padding(.vertical, 8)
            .background(Theme.bg).clipShape(RoundedRectangle(cornerRadius: 10))
        }
    }

    private func sliderField(_ label: String, value: Binding<Double>,
                             range: ClosedRange<Double>, step: Double,
                             prefix: String = "", suffix: String = "") -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(label).font(.caption.weight(.semibold)).foregroundStyle(Theme.textSecondary)
                Spacer()
                Text("\(prefix)\(trim(value.wrappedValue))\(suffix)")
                    .font(.subheadline.weight(.bold)).foregroundStyle(Theme.accent)
            }
            Slider(value: value, in: range, step: step).tint(Theme.accent)
        }
    }

    private func trim(_ v: Double) -> String {
        v.truncatingRemainder(dividingBy: 1) == 0 ? String(format: "%.0f", v) : String(format: "%.2g", v)
    }

    private func resultRow(_ label: String, _ value: String, _ color: Color) -> some View {
        HStack {
            Text(label).font(.subheadline).foregroundStyle(Theme.textSecondary)
            Spacer()
            Text(value).font(.title3.weight(.bold)).foregroundStyle(color)
        }
    }
}

#Preview {
    NavigationStack { RiskCalculatorView() }
}
