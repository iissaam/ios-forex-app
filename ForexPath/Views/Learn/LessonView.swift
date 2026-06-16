import SwiftUI

struct LessonView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    let chapter: Chapter
    let lesson: Lesson

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                Text(lesson.title)
                    .font(.title2.bold())
                    .foregroundStyle(Theme.textPrimary)

                // Body paragraphs
                VStack(alignment: .leading, spacing: 14) {
                    ForEach(paragraphs, id: \.self) { para in
                        Text(para)
                            .font(.body)
                            .foregroundStyle(Theme.textPrimary.opacity(0.92))
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }

                // Key points
                Card {
                    VStack(alignment: .leading, spacing: 10) {
                        Label("Key takeaways", systemImage: "key.fill")
                            .font(.subheadline.bold())
                            .foregroundStyle(Theme.gold)
                        ForEach(lesson.keyPoints, id: \.self) { point in
                            HStack(alignment: .top, spacing: 8) {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(Theme.bull)
                                    .font(.caption)
                                    .padding(.top, 2)
                                Text(point)
                                    .font(.subheadline)
                                    .foregroundStyle(Theme.textPrimary)
                                    .fixedSize(horizontal: false, vertical: true)
                            }
                        }
                    }
                }

                // Mark as read
                Button {
                    appState.markLessonRead(chapter: chapter.id, lesson: lesson.id)
                    dismiss()
                } label: {
                    Label(isRead ? "Read ✓" : "Mark as Read",
                          systemImage: isRead ? "checkmark.circle.fill" : "circle")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(isRead ? Theme.bull.opacity(0.25) : Theme.accent)
                        .foregroundStyle(isRead ? Theme.bull : .black)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                }
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle("Lesson")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var isRead: Bool {
        appState.isLessonRead(chapter: chapter.id, lesson: lesson.id)
    }

    private var paragraphs: [String] {
        lesson.body
            .components(separatedBy: "\n\n")
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }
    }
}
