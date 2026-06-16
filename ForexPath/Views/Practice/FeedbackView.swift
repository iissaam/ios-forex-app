import SwiftUI

struct FeedbackView: View {
    @Environment(\.dismiss) private var dismiss
    let feedback: Feedback
    let scenario: PracticeScenario
    @State private var ringProgress: CGFloat = 0

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 16) {
                    scoreHeader

                    if !feedback.positives.isEmpty {
                        section(title: "What you got right", icon: "checkmark.circle.fill",
                                color: Theme.bull, items: feedback.positives)
                    }
                    if !feedback.mistakes.isEmpty {
                        section(title: "What went wrong", icon: "xmark.circle.fill",
                                color: Theme.bear, items: feedback.mistakes)
                    }
                    if !feedback.corrections.isEmpty {
                        section(title: "How to correct it", icon: "wrench.and.screwdriver.fill",
                                color: Theme.gold, items: feedback.corrections)
                    }

                    // Model answer
                    Card {
                        VStack(alignment: .leading, spacing: 8) {
                            Label("Model answer", systemImage: "graduationcap.fill")
                                .font(.subheadline.bold())
                                .foregroundStyle(Theme.accent)
                            Text(feedback.modelAnswer)
                                .font(.subheadline)
                                .foregroundStyle(Theme.textPrimary.opacity(0.92))
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }

                    Button { dismiss() } label: {
                        Text("Got it")
                            .font(.subheadline.bold())
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Theme.accent)
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                    }
                }
                .padding(16)
            }
            .screenBackground()
            .navigationTitle("Feedback")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Close") { dismiss() }
                        .foregroundStyle(Theme.accent)
                }
            }
        }
    }

    private var scoreHeader: some View {
        Card {
            VStack(spacing: 12) {
                ZStack {
                    Circle()
                        .stroke(Theme.cardBorder, lineWidth: 10)
                    Circle()
                        .trim(from: 0, to: ringProgress)
                        .stroke(scoreColor, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                        .rotationEffect(.degrees(-90))
                        .onAppear {
                            withAnimation(.easeOut(duration: 0.8)) {
                                ringProgress = CGFloat(feedback.accuracy) / 100
                            }
                        }
                    VStack(spacing: 0) {
                        Text("\(feedback.accuracy)%")
                            .font(.title.bold())
                            .foregroundStyle(Theme.textPrimary)
                        Text(feedback.grade)
                            .font(.caption.weight(.bold))
                            .foregroundStyle(scoreColor)
                    }
                }
                .frame(width: 120, height: 120)

                HStack(spacing: 20) {
                    metric("Zone", "\(feedback.zoneScore)%",
                           feedback.zoneScore >= 60 ? Theme.bull : Theme.gold)
                    metric("Bias", feedback.biasCorrect ? "Correct" : "Wrong",
                           feedback.biasCorrect ? Theme.bull : Theme.bear)
                    if let rr = feedback.rr {
                        metric("R:R", String(format: "1:%.1f", rr),
                               rr >= 2 ? Theme.bull : Theme.gold)
                    }
                }
            }
        }
    }

    private func metric(_ label: String, _ value: String, _ color: Color) -> some View {
        VStack(spacing: 2) {
            Text(value).font(.subheadline.bold()).foregroundStyle(color)
            Text(label).font(.caption2).foregroundStyle(Theme.textSecondary)
        }
    }

    private var scoreColor: Color {
        switch feedback.accuracy {
        case 65...100: return Theme.bull
        case 40..<65:  return Theme.gold
        default:        return Theme.bear
        }
    }

    private func section(title: String, icon: String, color: Color, items: [String]) -> some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                Label(title, systemImage: icon)
                    .font(.subheadline.bold())
                    .foregroundStyle(color)
                ForEach(items, id: \.self) { item in
                    HStack(alignment: .top, spacing: 8) {
                        Circle().fill(color).frame(width: 5, height: 5).padding(.top, 6)
                        Text(item)
                            .font(.subheadline)
                            .foregroundStyle(Theme.textPrimary)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }
}
