import SwiftUI

/// A "trading session": run 5 random drills back-to-back, then get a scorecard.
/// This trains discipline over a SERIES of trades, not single shots (Chapter 8).
struct SessionView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var scenarios: [PracticeScenario]
    @State private var index = 0
    @State private var accuracies: [Int] = []
    @State private var finished = false

    init() {
        _scenarios = State(initialValue: Array(PracticeData.scenarios.shuffled().prefix(5)))
    }

    var body: some View {
        NavigationStack {
            Group {
                if finished {
                    scorecard
                } else {
                    PracticeScenarioView(scenario: scenarios[index]) { acc in
                        accuracies.append(acc)
                        if index + 1 < scenarios.count { index += 1 }
                        else { finished = true }
                    }
                    .id(index)
                    .toolbar {
                        ToolbarItem(placement: .topBarLeading) {
                            Button("Close") { dismiss() }.foregroundStyle(Theme.textSecondary)
                        }
                        ToolbarItem(placement: .principal) {
                            Text("Drill \(index + 1) of \(scenarios.count)")
                                .font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                        }
                    }
                }
            }
        }
    }

    private var average: Int {
        guard !accuracies.isEmpty else { return 0 }
        return accuracies.reduce(0, +) / accuracies.count
    }
    private var passed: Int { accuracies.filter { $0 >= 65 }.count }

    private var scorecard: some View {
        ScrollView {
            VStack(spacing: 18) {
                Image(systemName: average >= 65 ? "trophy.fill" : "chart.line.uptrend.xyaxis")
                    .font(.system(size: 60))
                    .foregroundStyle(average >= 65 ? Theme.gold : Theme.accent)
                    .padding(.top, 20)

                Text("Session Complete")
                    .font(.title.bold()).foregroundStyle(Theme.textPrimary)

                Text("\(average)%")
                    .font(.system(size: 52, weight: .heavy))
                    .foregroundStyle(average >= 65 ? Theme.bull : Theme.gold)
                Text("average accuracy · \(passed)/\(accuracies.count) drills passed")
                    .font(.subheadline).foregroundStyle(Theme.textSecondary)

                Card {
                    VStack(spacing: 10) {
                        ForEach(Array(scenarios.enumerated()), id: \.offset) { i, scenario in
                            HStack {
                                Text("\(i + 1).").font(.caption.bold()).foregroundStyle(Theme.textSecondary)
                                Text(scenario.title).font(.subheadline).foregroundStyle(Theme.textPrimary)
                                Spacer()
                                if i < accuracies.count {
                                    Text("\(accuracies[i])%")
                                        .font(.subheadline.bold())
                                        .foregroundStyle(accuracies[i] >= 65 ? Theme.bull : Theme.gold)
                                }
                            }
                            if i < scenarios.count - 1 { Divider().overlay(Theme.cardBorder) }
                        }
                    }
                }

                Text(coaching)
                    .font(.caption).foregroundStyle(Theme.textSecondary)
                    .multilineTextAlignment(.center).padding(.horizontal, 8)

                VStack(spacing: 10) {
                    Button { newSession() } label: {
                        Label("New Session", systemImage: "arrow.clockwise")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity).padding(.vertical, 14)
                            .background(Theme.accent).foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                    Button { dismiss() } label: {
                        Text("Done")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity).padding(.vertical, 14)
                            .background(Theme.card).foregroundStyle(Theme.textPrimary)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(RoundedRectangle(cornerRadius: 12).stroke(Theme.cardBorder))
                    }
                }
            }
            .padding(16)
        }
        .screenBackground()
        .onAppear { if average >= 65 { Haptics.success() } }
    }

    private var coaching: String {
        if average >= 80 { return "Excellent reads across the board. This is the consistency you want before going to a funded/live demo." }
        if average >= 65 { return "Solid session. Review the drills you missed and run another — repetition builds the pattern recognition." }
        return "Mixed session — that's normal early on. Revisit the related Learn chapters, then run the drills again. Focus beats speed."
    }

    private func newSession() {
        scenarios = Array(PracticeData.scenarios.shuffled().prefix(5))
        index = 0
        accuracies = []
        finished = false
    }
}

#Preview {
    SessionView().environmentObject(AppState())
}
