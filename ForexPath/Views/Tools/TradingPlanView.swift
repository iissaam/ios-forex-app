import SwiftUI

/// The editable one-page trading plan (Chapter 8). Read before every session.
struct TradingPlanView: View {
    @EnvironmentObject var appState: AppState
    @State private var draft = TradingPlan.recommended
    @State private var savedFlash = false

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Card {
                    VStack(alignment: .leading, spacing: 6) {
                        Label("Your one-page plan", systemImage: "list.bullet.clipboard")
                            .font(.headline).foregroundStyle(Theme.textPrimary)
                        Text("Read this before every session. If a trade idea doesn't fit the plan, the answer is automatic: no trade.")
                            .font(.caption).foregroundStyle(Theme.textSecondary)
                    }
                }

                field("Pairs", text: $draft.pairs, icon: "dollarsign.circle")
                field("Timeframes", text: $draft.timeframes, icon: "clock")
                field("Entry setup (one sentence)", text: $draft.entrySetup, icon: "scope", multiline: true)
                field("Stop-loss rule", text: $draft.stopRule, icon: "xmark.shield", multiline: true)
                field("Take-profit rule", text: $draft.targetRule, icon: "target", multiline: true)
                field("Risk per trade", text: $draft.riskPerTrade, icon: "percent")
                field("Max trades / day", text: $draft.maxTradesPerDay, icon: "number")
                field("Max loss / day", text: $draft.maxLossPerDay, icon: "hand.raised")
                field("Sessions", text: $draft.sessions, icon: "globe")

                Button {
                    appState.savePlan(draft)
                    Haptics.success()
                    savedFlash = true
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { savedFlash = false }
                } label: {
                    Label(savedFlash ? "Saved ✓" : "Save Plan",
                          systemImage: savedFlash ? "checkmark.circle.fill" : "square.and.arrow.down")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity).padding(.vertical, 14)
                        .background(savedFlash ? Theme.bull : Theme.accent)
                        .foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }

                Button("Reset to recommended") { draft = .recommended }
                    .font(.caption.weight(.semibold))
                    .foregroundStyle(Theme.textSecondary)
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle("Trading Plan")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear { draft = appState.plan }
    }

    private func field(_ label: String, text: Binding<String>,
                       icon: String, multiline: Bool = false) -> some View {
        Card {
            VStack(alignment: .leading, spacing: 8) {
                Label(label, systemImage: icon)
                    .font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                if multiline {
                    TextField("", text: text, axis: .vertical)
                        .lineLimit(2...5)
                        .foregroundStyle(Theme.textPrimary)
                        .font(.subheadline)
                } else {
                    TextField("", text: text)
                        .foregroundStyle(Theme.textPrimary)
                        .font(.subheadline)
                }
            }
        }
    }
}

#Preview {
    NavigationStack { TradingPlanView().environmentObject(AppState()) }
}
