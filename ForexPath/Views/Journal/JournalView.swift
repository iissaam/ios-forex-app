import SwiftUI

struct JournalView: View {
    @EnvironmentObject var appState: AppState
    @State private var editing: TradeEntry? = nil
    @State private var showingAdd = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    // Quick tools
                    HStack(spacing: 10) {
                        NavigationLink {
                            RiskCalculatorView()
                        } label: {
                            toolButton("Calculator", "function", Theme.accent)
                        }
                        NavigationLink {
                            BacktestView()
                        } label: {
                            toolButton("Backtest", "testtube.2", Theme.bull)
                        }
                        NavigationLink {
                            TradingPlanView()
                        } label: {
                            toolButton("Plan", "list.bullet.clipboard", Theme.gold)
                        }
                    }

                    statsCard

                    if appState.trades.isEmpty {
                        emptyState
                    } else {
                        ForEach(appState.trades) { trade in
                            Button { editing = trade } label: { TradeRow(trade: trade) }
                                .buttonStyle(.plain)
                        }
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Journal")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { showingAdd = true } label: {
                        Image(systemName: "plus.circle.fill").foregroundStyle(Theme.accent)
                    }
                }
            }
            .sheet(isPresented: $showingAdd) {
                AddTradeView(existing: nil)
            }
            .sheet(item: $editing) { trade in
                AddTradeView(existing: trade)
            }
        }
    }

    private func toolButton(_ title: String, _ icon: String, _ color: Color) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon).font(.title3)
            Text(title).font(.caption.weight(.semibold))
        }
        .frame(maxWidth: .infinity).padding(.vertical, 16)
        .background(color.opacity(0.15)).foregroundStyle(color)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(color.opacity(0.3), lineWidth: 1))
    }

    private var statsCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 12) {
                Text("Performance")
                    .font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                HStack(spacing: 10) {
                    stat("\(appState.tradeCount)", "Trades", Theme.textPrimary)
                    stat("\(appState.winRate)%", "Win rate", Theme.bull)
                    stat("\(appState.planAdherence)%", "Plan kept", Theme.accent)
                    stat(String(format: "1:%.1f", appState.avgRR), "Avg R:R", Theme.gold)
                }
                if appState.tradeCount > 0 {
                    Text(coachingNote)
                        .font(.caption).foregroundStyle(Theme.textSecondary)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
        }
    }

    /// Grade PROCESS, not just profit (Chapter 8).
    private var coachingNote: String {
        if appState.planAdherence < 70 {
            return "Your plan-adherence is low. Win or lose, following your plan is the habit that compounds — aim to keep it above 80%."
        }
        if appState.avgRR < 2 {
            return "Your average R:R is under 1:2. Be pickier with entries so reward is at least double your risk."
        }
        return "Strong discipline — high plan-adherence with healthy R:R. Keep journaling every trade and review weekly."
    }

    private var emptyState: some View {
        Card {
            VStack(spacing: 10) {
                Image(systemName: "square.and.pencil")
                    .font(.largeTitle).foregroundStyle(Theme.textSecondary)
                Text("No trades logged yet")
                    .font(.headline).foregroundStyle(Theme.textPrimary)
                Text("Tap + to log your first demo trade. Record the setup, your R:R, the result, and whether you followed your plan. This is how you actually improve.")
                    .font(.caption).multilineTextAlignment(.center)
                    .foregroundStyle(Theme.textSecondary)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 12)
        }
    }

    private func stat(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            Text(value).font(.headline.bold()).foregroundStyle(color).minimumScaleFactor(0.6).lineLimit(1)
            Text(label).font(.caption2).foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(Theme.bg)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

private struct TradeRow: View {
    let trade: TradeEntry

    private var outcomeColor: Color {
        switch trade.outcome {
        case .win: return Theme.bull
        case .loss: return Theme.bear
        case .breakeven: return Theme.textSecondary
        }
    }

    var body: some View {
        Card(padding: 14) {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Image(systemName: trade.direction.icon)
                        .foregroundStyle(trade.direction == .long ? Theme.bull : Theme.bear)
                    Text(trade.pair).font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                    Spacer()
                    Tag(text: trade.outcome.rawValue, color: outcomeColor)
                }
                if !trade.setup.isEmpty {
                    Text(trade.setup).font(.caption).foregroundStyle(Theme.textSecondary).lineLimit(1)
                }
                HStack(spacing: 12) {
                    Label(String(format: "1:%.1f", trade.riskReward), systemImage: "arrow.left.arrow.right")
                        .font(.caption2).foregroundStyle(Theme.gold)
                    Label(trade.followedPlan ? "Followed plan" : "Off plan",
                          systemImage: trade.followedPlan ? "checkmark.seal" : "exclamationmark.triangle")
                        .font(.caption2)
                        .foregroundStyle(trade.followedPlan ? Theme.bull : Theme.bear)
                    Spacer()
                    Text(trade.date, style: .date).font(.caption2).foregroundStyle(Theme.textSecondary)
                }
            }
        }
    }
}

#Preview {
    JournalView().environmentObject(AppState())
}
