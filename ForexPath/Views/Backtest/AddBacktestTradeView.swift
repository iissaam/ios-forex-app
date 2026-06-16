import SwiftUI

struct AddBacktestTradeView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss

    @State private var trade = BacktestTrade()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Card {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Direction").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                            Picker("", selection: $trade.direction) {
                                ForEach(TradeDirection.allCases) { Text($0.rawValue).tag($0) }
                            }.pickerStyle(.segmented)
                        }
                    }

                    Card {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("Result (R)").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                                Spacer()
                                Text(String(format: "%+.2fR", trade.rMultiple))
                                    .font(.title3.bold())
                                    .foregroundStyle(resultColor)
                            }
                            Slider(value: $trade.rMultiple, in: -3...8, step: 0.25).tint(resultColor)
                            HStack {
                                quick("-1R (full stop)", -1)
                                quick("0 (BE)", 0)
                                quick("+2R", 2)
                                quick("+3R", 3)
                            }
                            Text("Measure the trade's outcome in units of risk: a full stop loss = −1R, a winner that made twice your risk = +2R, a scratch ≈ 0.")
                                .font(.caption2).foregroundStyle(Theme.textSecondary)
                        }
                    }

                    Card {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Note (optional)").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                            TextField("e.g. EUR/USD pullback long", text: $trade.note, axis: .vertical)
                                .lineLimit(1...3).foregroundStyle(Theme.textPrimary).font(.subheadline)
                        }
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Log Test Trade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }.foregroundStyle(Theme.textSecondary)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        appState.addBacktestTrade(trade)
                        Haptics.success()
                        dismiss()
                    }.font(.body.bold()).foregroundStyle(Theme.accent)
                }
            }
        }
    }

    private var resultColor: Color {
        trade.rMultiple > 0 ? Theme.bull : (trade.rMultiple < 0 ? Theme.bear : Theme.textSecondary)
    }

    private func quick(_ label: String, _ r: Double) -> some View {
        Button { trade.rMultiple = r } label: {
            Text(label)
                .font(.caption2.weight(.semibold))
                .padding(.horizontal, 8).padding(.vertical, 6)
                .frame(maxWidth: .infinity)
                .background(Theme.bg)
                .foregroundStyle(Theme.textSecondary)
                .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Theme.cardBorder))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    AddBacktestTradeView().environmentObject(AppState())
}
