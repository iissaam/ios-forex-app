import SwiftUI

struct ProgressDashboardView: View {
    @EnvironmentObject var appState: AppState
    @State private var showResetConfirm = false

    private let chapters = CurriculumData.chapters
    private let scenarios = PracticeData.scenarios

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    overviewCard
                    chaptersCard
                    practiceCard

                    Button(role: .destructive) {
                        showResetConfirm = true
                    } label: {
                        Label("Reset all progress", systemImage: "trash")
                            .font(.subheadline.weight(.semibold))
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(Theme.bear.opacity(0.15))
                            .foregroundStyle(Theme.bear)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Progress")
            .alert("Reset everything?", isPresented: $showResetConfirm) {
                Button("Cancel", role: .cancel) {}
                Button("Reset", role: .destructive) { appState.resetAll() }
            } message: {
                Text("This clears all read lessons, quiz scores and practice results.")
            }
        }
    }

    private var overviewCard: some View {
        let progress = appState.overallProgress(totalChapters: chapters.count)
        return Card {
            VStack(spacing: 14) {
                Text("Your Journey")
                    .font(.headline)
                    .foregroundStyle(Theme.textPrimary)
                    .frame(maxWidth: .infinity, alignment: .leading)

                HStack(spacing: 14) {
                    statTile("\(appState.completedChapters)/\(chapters.count)", "Chapters", Theme.accent)
                    statTile("\(attemptedScenarios)/\(scenarios.count)", "Drills", Theme.gold)
                    statTile("\(avgPracticeText)", "Avg score", Theme.bull)
                }

                ProgressView(value: progress).tint(Theme.accent)
                Text(progress >= 1
                     ? "All chapters mastered. Keep drilling Practice to stay sharp."
                     : "Master each chapter's quiz to unlock the next. Stay focused on one step at a time.")
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
    }

    private var chaptersCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 12) {
                Text("Chapters")
                    .font(.subheadline.bold())
                    .foregroundStyle(Theme.textPrimary)
                ForEach(chapters) { chapter in
                    HStack {
                        Image(systemName: appState.quizPassed(chapter.id)
                              ? "checkmark.seal.fill" : "circle")
                            .foregroundStyle(appState.quizPassed(chapter.id) ? Theme.bull : Theme.textSecondary)
                        Text(chapter.title)
                            .font(.caption)
                            .foregroundStyle(Theme.textPrimary)
                        Spacer()
                        let s = appState.quizScore(for: chapter.id)
                        Text(s > 0 ? "\(s)/5" : "—")
                            .font(.caption.weight(.bold))
                            .foregroundStyle(s >= AppState.passMark ? Theme.bull : Theme.textSecondary)
                    }
                }
            }
        }
    }

    private var practiceCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 12) {
                Text("Practice Drills")
                    .font(.subheadline.bold())
                    .foregroundStyle(Theme.textPrimary)
                ForEach(scenarios) { scenario in
                    HStack {
                        Text(scenario.title)
                            .font(.caption)
                            .foregroundStyle(Theme.textPrimary)
                        Spacer()
                        if let best = appState.practiceBest[scenario.id] {
                            Text("\(best)%")
                                .font(.caption.weight(.bold))
                                .foregroundStyle(best >= 65 ? Theme.bull : Theme.gold)
                        } else {
                            Text("—").font(.caption).foregroundStyle(Theme.textSecondary)
                        }
                    }
                }
            }
        }
    }

    private func statTile(_ value: String, _ label: String, _ color: Color) -> some View {
        VStack(spacing: 4) {
            Text(value).font(.title3.bold()).foregroundStyle(color)
            Text(label).font(.caption2).foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 10)
        .background(Theme.bg)
        .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }

    private var attemptedScenarios: Int { appState.practiceBest.count }

    private var avgPracticeText: String {
        let values = appState.practiceBest.values
        guard !values.isEmpty else { return "—" }
        return "\(values.reduce(0, +) / values.count)%"
    }
}

#Preview {
    ProgressDashboardView().environmentObject(AppState())
}
