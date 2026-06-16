import SwiftUI

struct ChapterDetailView: View {
    @EnvironmentObject var appState: AppState
    let chapter: Chapter

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Intro
                Card {
                    VStack(alignment: .leading, spacing: 8) {
                        Image(systemName: chapter.icon)
                            .font(.title2)
                            .foregroundStyle(Theme.accent)
                        Text(chapter.title)
                            .font(.title3.bold())
                            .foregroundStyle(Theme.textPrimary)
                        Text(chapter.subtitle)
                            .font(.subheadline)
                            .foregroundStyle(Theme.textSecondary)
                    }
                }

                // Lessons
                VStack(alignment: .leading, spacing: 10) {
                    Text("LESSONS")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Theme.textSecondary)

                    ForEach(chapter.lessons) { lesson in
                        NavigationLink {
                            LessonView(chapter: chapter, lesson: lesson)
                        } label: {
                            LessonRow(
                                lesson: lesson,
                                read: appState.isLessonRead(chapter: chapter.id, lesson: lesson.id)
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }

                // Quiz entry
                quizCard
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle("Chapter \(chapter.id)")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var quizCard: some View {
        let allRead = appState.readLessonCount(in: chapter) == chapter.lessons.count
        let passed = appState.quizPassed(chapter.id)
        let best = appState.quizScore(for: chapter.id)

        return Card {
            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Image(systemName: "checklist")
                        .foregroundStyle(Theme.gold)
                    Text("Chapter Quiz")
                        .font(.headline)
                        .foregroundStyle(Theme.textPrimary)
                    Spacer()
                    if passed {
                        Tag(text: "Passed \(best)/5", color: Theme.bull)
                    } else if best > 0 {
                        Tag(text: "Best \(best)/5", color: Theme.gold)
                    }
                }

                Text("Answer 5 questions. Score \(AppState.passMark)/5 or better to unlock the next chapter.")
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)

                if !allRead {
                    Text("Read all \(chapter.lessons.count) lessons first to take the quiz.")
                        .font(.caption2)
                        .foregroundStyle(Theme.bear)
                }

                NavigationLink {
                    QuizView(chapter: chapter)
                } label: {
                    Text(passed ? "Retake Quiz" : "Start Quiz")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(allRead ? Theme.accent : Color.gray.opacity(0.4))
                        .foregroundStyle(.black)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
                .disabled(!allRead)
            }
        }
    }
}

private struct LessonRow: View {
    let lesson: Lesson
    let read: Bool

    var body: some View {
        Card(padding: 14) {
            HStack(spacing: 12) {
                Image(systemName: read ? "checkmark.circle.fill" : "circle")
                    .foregroundStyle(read ? Theme.bull : Theme.textSecondary)
                Text(lesson.title)
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(Theme.textPrimary)
                Spacer()
                Image(systemName: "chevron.right")
                    .font(.caption2.weight(.bold))
                    .foregroundStyle(Theme.textSecondary)
            }
        }
    }
}
