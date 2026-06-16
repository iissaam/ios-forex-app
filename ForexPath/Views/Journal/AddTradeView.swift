import SwiftUI

struct AddTradeView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss

    let existing: TradeEntry?
    @State private var entry: TradeEntry

    init(existing: TradeEntry?) {
        self.existing = existing
        _entry = State(initialValue: existing ?? TradeEntry())
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Card {
                        VStack(spacing: 16) {
                            labeled("Date") {
                                DatePicker("", selection: $entry.date, displayedComponents: .date)
                                    .labelsHidden().tint(Theme.accent)
                            }
                            labeled("Pair") {
                                TextField("EUR/USD", text: $entry.pair)
                                    .multilineTextAlignment(.trailing)
                                    .foregroundStyle(Theme.textPrimary)
                            }
                            labeled("Direction") {
                                Picker("", selection: $entry.direction) {
                                    ForEach(TradeDirection.allCases) { Text($0.rawValue).tag($0) }
                                }.pickerStyle(.segmented)
                            }
                        }
                    }

                    Card {
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Setup").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                            TextField("e.g. Bullish OB in discount after sweep", text: $entry.setup, axis: .vertical)
                                .lineLimit(1...3).foregroundStyle(Theme.textPrimary).font(.subheadline)

                            HStack {
                                Text("Planned R:R").font(.caption.weight(.semibold)).foregroundStyle(Theme.textSecondary)
                                Spacer()
                                Text(String(format: "1 : %.1f", entry.riskReward))
                                    .font(.subheadline.bold()).foregroundStyle(Theme.gold)
                            }
                            Slider(value: $entry.riskReward, in: 0.5...6, step: 0.5).tint(Theme.gold)
                        }
                    }

                    Card {
                        VStack(spacing: 16) {
                            labeled("Outcome") {
                                Picker("", selection: $entry.outcome) {
                                    ForEach(TradeOutcome.allCases) { Text($0.rawValue).tag($0) }
                                }.pickerStyle(.segmented)
                            }
                            Toggle(isOn: $entry.followedPlan) {
                                Text("I followed my trading plan")
                                    .font(.subheadline).foregroundStyle(Theme.textPrimary)
                            }.tint(Theme.bull)
                        }
                    }

                    Card {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Notes").font(.caption.weight(.bold)).foregroundStyle(Theme.accent)
                            TextField("What did you see? What would you change?",
                                      text: $entry.notes, axis: .vertical)
                                .lineLimit(3...8).foregroundStyle(Theme.textPrimary).font(.subheadline)
                        }
                    }

                    if existing != nil {
                        Button(role: .destructive) {
                            appState.deleteTrade(entry); dismiss()
                        } label: {
                            Label("Delete trade", systemImage: "trash")
                                .font(.subheadline.weight(.semibold))
                                .frame(maxWidth: .infinity).padding(.vertical, 12)
                                .background(Theme.bear.opacity(0.15)).foregroundStyle(Theme.bear)
                                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        }
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle(existing == nil ? "Log Trade" : "Edit Trade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }.foregroundStyle(Theme.textSecondary)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        if existing == nil { appState.addTrade(entry) }
                        else { appState.updateTrade(entry) }
                        Haptics.success()
                        dismiss()
                    }
                    .font(.body.bold()).foregroundStyle(Theme.accent)
                }
            }
        }
    }

    private func labeled<Content: View>(_ label: String, @ViewBuilder content: () -> Content) -> some View {
        HStack {
            Text(label).font(.subheadline).foregroundStyle(Theme.textSecondary)
            Spacer()
            content()
        }
    }
}

#Preview {
    AddTradeView(existing: nil).environmentObject(AppState())
}
