import SwiftUI

struct LearnHomeView: View {
    @EnvironmentObject var appState: AppState
    private let chapters = CurriculumData.chapters

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    header

                    ForEach(chapters) { chapter in
                        let unlocked = appState.isChapterUnlocked(chapter, in: chapters)
                        if unlocked {
                            NavigationLink {
                                ChapterDetailView(chapter: chapter)
                            } label: {
                                ChapterRow(chapter: chapter, unlocked: true)
                            }
                            .buttonStyle(.plain)
                        } else {
                            ChapterRow(chapter: chapter, unlocked: false)
                        }
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Learn Forex")
        }
    }

    private var header: some View {
        let progress = appState.overallProgress(totalChapters: chapters.count)
        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundStyle(Theme.accent)
                Text("Your path to profitable trading")
                    .font(.headline)
                    .foregroundStyle(Theme.textPrimary)
            }
            Text("Eight focused chapters — no fluff, no 50 indicators. Learn the read, pass the quiz to unlock the next chapter, then drill it live in Practice.")
                .font(.subheadline)
                .foregroundStyle(Theme.textSecondary)

            ProgressView(value: progress)
                .tint(Theme.accent)
            Text("\(appState.completedChapters) / \(chapters.count) chapters mastered")
                .font(.caption)
                .foregroundStyle(Theme.textSecondary)
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Theme.heroGradient)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 18, style: .continuous)
            .stroke(Theme.accent.opacity(0.25), lineWidth: 1))
    }
}

private struct ChapterRow: View {
    @EnvironmentObject var appState: AppState
    let chapter: Chapter
    let unlocked: Bool

    var body: some View {
        Card {
            HStack(spacing: 14) {
                ZStack {
                    Circle()
                        .fill(unlocked ? Theme.accent.opacity(0.18) : Color.white.opacity(0.05))
                        .frame(width: 46, height: 46)
                    Image(systemName: unlocked ? chapter.icon : "lock.fill")
                        .foregroundStyle(unlocked ? Theme.accent : Theme.textSecondary)
                        .font(.system(size: 18, weight: .semibold))
                }

                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 6) {
                        Text("Chapter \(chapter.id)")
                            .font(.caption2.weight(.bold))
                            .foregroundStyle(Theme.textSecondary)
                        if appState.quizPassed(chapter.id) {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.caption2)
                                .foregroundStyle(Theme.bull)
                        }
                    }
                    Text(chapter.title)
                        .font(.headline)
                        .foregroundStyle(unlocked ? Theme.textPrimary : Theme.textSecondary)
                    Text(unlocked ? chapter.subtitle : "Pass the previous chapter's quiz to unlock.")
                        .font(.caption)
                        .foregroundStyle(Theme.textSecondary)
                        .lineLimit(2)
                }

                Spacer()

                if unlocked {
                    Image(systemName: "chevron.right")
                        .foregroundStyle(Theme.textSecondary)
                        .font(.caption.weight(.bold))
                }
            }
        }
        .opacity(unlocked ? 1 : 0.6)
    }
}

#Preview {
    LearnHomeView().environmentObject(AppState())
}
