import Foundation

/// One chapter of the focused curriculum: a few lessons + a 5-question quiz.
struct Chapter: Identifiable {
    let id: Int
    let title: String
    let subtitle: String
    let icon: String          // SF Symbol name
    let lessons: [Lesson]
    let quiz: [QuizQuestion]
}

/// A single teaching unit inside a chapter.
struct Lesson: Identifiable {
    let id: Int
    let title: String
    let body: String          // main text, paragraphs separated by blank lines
    let keyPoints: [String]   // the must-remember takeaways
}

/// A multiple-choice quiz question.
struct QuizQuestion: Identifiable {
    let id: Int
    let prompt: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
}
