import SwiftUI

struct PracticeHomeView: View {
    @EnvironmentObject var appState: AppState
    @State private var showSession = false
    private let scenarios = PracticeData.scenarios

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    Card {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Apply what you learned", systemImage: "scope")
                                .font(.headline)
                                .foregroundStyle(Theme.textPrimary)
                            Text("Each drill shows a real-style chart. Drag a box to mark the zone, pick your bias, optionally plan your stop & target for R:R, and submit — then get specific feedback on what to fix.")
                                .font(.subheadline)
                                .foregroundStyle(Theme.textSecondary)
                        }
                    }

                    Button { showSession = true } label: {
                        HStack {
                            Image(systemName: "bolt.fill")
                            VStack(alignment: .leading, spacing: 2) {
                                Text("Start a Session").font(.subheadline.bold())
                                Text("5 random drills · graded scorecard")
                                    .font(.caption2).opacity(0.9)
                            }
                            Spacer()
                            Image(systemName: "chevron.right").font(.caption.bold())
                        }
                        .padding(16)
                        .frame(maxWidth: .infinity)
                        .background(Theme.heroGradient)
                        .foregroundStyle(Theme.textPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Theme.accent.opacity(0.3)))
                    }

                    ForEach(scenarios) { scenario in
                        NavigationLink {
                            PracticeScenarioView(scenario: scenario)
                        } label: {
                            ScenarioRow(scenario: scenario,
                                        best: appState.practiceBest[scenario.id])
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Practice")
            .fullScreenCover(isPresented: $showSession) {
                SessionView()
            }
        }
    }
}

private struct ScenarioRow: View {
    let scenario: PracticeScenario
    let best: Int?

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Tag(text: scenario.concept)
                    Spacer()
                    Text("\(scenario.pair) · \(scenario.timeframe)")
                        .font(.caption2.weight(.semibold))
                        .foregroundStyle(Theme.textSecondary)
                }
                Text(scenario.title)
                    .font(.headline)
                    .foregroundStyle(Theme.textPrimary)
                Text(scenario.task)
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
                    .lineLimit(2)

                HStack {
                    Label("Chapter \(scenario.relatedChapter)", systemImage: "book")
                        .font(.caption2)
                        .foregroundStyle(Theme.textSecondary)
                    Spacer()
                    if let best {
                        HStack(spacing: 4) {
                            Image(systemName: "star.fill").font(.caption2)
                            Text("Best \(best)%")
                                .font(.caption2.weight(.bold))
                        }
                        .foregroundStyle(best >= 65 ? Theme.bull : Theme.gold)
                    } else {
                        Text("Not attempted")
                            .font(.caption2)
                            .foregroundStyle(Theme.textSecondary)
                    }
                }
            }
        }
    }
}

#Preview {
    PracticeHomeView().environmentObject(AppState())
}
