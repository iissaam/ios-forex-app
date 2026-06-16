import SwiftUI

struct QuizView: View {
    @EnvironmentObject var appState: AppState
    @Environment(\.dismiss) private var dismiss
    let chapter: Chapter

    @State private var index = 0
    @State private var selected: Int? = nil
    @State private var answered = false
    @State private var score = 0
    @State private var finished = false

    var body: some View {
        Group {
            if finished {
                resultView
            } else {
                questionView
            }
        }
        .screenBackground()
        .navigationTitle("Quiz")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var question: QuizQuestion { chapter.quiz[index] }

    private var questionView: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                // Progress
                HStack {
                    Text("Question \(index + 1) of \(chapter.quiz.count)")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Theme.textSecondary)
                    Spacer()
                    Text("Score \(score)")
                        .font(.caption.weight(.bold))
                        .foregroundStyle(Theme.gold)
                }
                ProgressView(value: Double(index), total: Double(chapter.quiz.count))
                    .tint(Theme.accent)

                Text(question.prompt)
                    .font(.title3.bold())
                    .foregroundStyle(Theme.textPrimary)
                    .fixedSize(horizontal: false, vertical: true)

                // Options
                VStack(spacing: 10) {
                    ForEach(question.options.indices, id: \.self) { i in
                        optionButton(i)
                    }
                }

                if answered {
                    explanationCard
                    Button(action: next) {
                        Text(index + 1 < chapter.quiz.count ? "Next Question" : "See Results")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Theme.accent)
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
            }
            .padding(16)
        }
    }

    private func optionButton(_ i: Int) -> some View {
        let isCorrect = i == question.correctIndex
        let isSelected = selected == i

        var bg: Color = Theme.card
        var border: Color = Theme.cardBorder
        if answered {
            if isCorrect { bg = Theme.bull.opacity(0.22); border = Theme.bull }
            else if isSelected { bg = Theme.bear.opacity(0.22); border = Theme.bear }
        } else if isSelected {
            border = Theme.accent
        }

        return Button {
            guard !answered else { return }
            selected = i
            answered = true
            if isCorrect { score += 1; Haptics.success() } else { Haptics.error() }
        } label: {
            HStack {
                Text(question.options[i])
                    .font(.subheadline)
                    .foregroundStyle(Theme.textPrimary)
                    .multilineTextAlignment(.leading)
                Spacer()
                if answered && isCorrect {
                    Image(systemName: "checkmark.circle.fill").foregroundStyle(Theme.bull)
                } else if answered && isSelected {
                    Image(systemName: "xmark.circle.fill").foregroundStyle(Theme.bear)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(bg)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(border, lineWidth: 1.5)
            )
        }
        .buttonStyle(.plain)
    }

    private var explanationCard: some View {
        Card {
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: "lightbulb.fill")
                    .foregroundStyle(Theme.gold)
                Text(question.explanation)
                    .font(.caption)
                    .foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private func next() {
        if index + 1 < chapter.quiz.count {
            index += 1
            selected = nil
            answered = false
        } else {
            appState.recordQuiz(chapterID: chapter.id, score: score)
            finished = true
        }
    }

    // MARK: - Result

    private var resultView: some View {
        let passed = score >= AppState.passMark
        return VStack(spacing: 22) {
            Spacer()
            Image(systemName: passed ? "checkmark.seal.fill" : "arrow.counterclockwise.circle.fill")
                .font(.system(size: 70))
                .foregroundStyle(passed ? Theme.bull : Theme.gold)

            Text(passed ? "Chapter Passed!" : "Almost there")
                .font(.title.bold())
                .foregroundStyle(Theme.textPrimary)

            Text("You scored \(score) / \(chapter.quiz.count)")
                .font(.title3)
                .foregroundStyle(Theme.textSecondary)

            Text(passed
                 ? "The next chapter is unlocked. Reinforce this in the Practice section."
                 : "You need \(AppState.passMark)/5 to unlock the next chapter. Review the lessons and try again — repetition is how this sticks.")
                .font(.subheadline)
                .multilineTextAlignment(.center)
                .foregroundStyle(Theme.textSecondary)
                .padding(.horizontal, 24)

            VStack(spacing: 10) {
                if !passed {
                    Button {
                        index = 0; selected = nil; answered = false; score = 0; finished = false
                    } label: {
                        Text("Retry Quiz")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Theme.accent)
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
                Button {
                    dismiss()
                } label: {
                    Text("Back to Chapter")
                        .font(.subheadline.bold())
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Theme.card)
                        .foregroundStyle(Theme.textPrimary)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Theme.cardBorder))
                }
            }
            .padding(.horizontal, 24)
            Spacer()
        }
    }
}
