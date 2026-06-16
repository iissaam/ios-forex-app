import Foundation
import SwiftUI

/// App-wide progress store. Persists to UserDefaults via a Codable snapshot.
@MainActor
final class AppState: ObservableObject {
    /// Keys "chapterID-lessonID" of lessons the user marked as read.
    @Published var readLessons: Set<String> = []
    /// Best quiz score per chapter id (0...5).
    @Published var quizScores: [Int: Int] = [:]
    /// Best practice accuracy per scenario id (0...100).
    @Published var practiceBest: [Int: Int] = [:]
    /// Journaled trades, newest first.
    @Published var trades: [TradeEntry] = []
    /// The user's one-page trading plan.
    @Published var plan: TradingPlan = .recommended
    /// Trades logged while back-/forward-testing a strategy.
    @Published var backtestTrades: [BacktestTrade] = []

    private let storageKey = "forexpath.progress.v1"

    // Passing a quiz requires at least 4 / 5 correct.
    static let passMark = 4

    init() { load() }

    // MARK: - Lessons

    func lessonKey(chapter: Int, lesson: Int) -> String { "\(chapter)-\(lesson)" }

    func isLessonRead(chapter: Int, lesson: Int) -> Bool {
        readLessons.contains(lessonKey(chapter: chapter, lesson: lesson))
    }

    func markLessonRead(chapter: Int, lesson: Int) {
        readLessons.insert(lessonKey(chapter: chapter, lesson: lesson))
        save()
    }

    func readLessonCount(in chapter: Chapter) -> Int {
        chapter.lessons.filter { isLessonRead(chapter: chapter.id, lesson: $0.id) }.count
    }

    // MARK: - Quizzes

    func quizScore(for chapterID: Int) -> Int { quizScores[chapterID] ?? 0 }

    func quizPassed(_ chapterID: Int) -> Bool { quizScore(for: chapterID) >= AppState.passMark }

    func recordQuiz(chapterID: Int, score: Int) {
        if score > quizScore(for: chapterID) {
            quizScores[chapterID] = score
            save()
        }
    }

    // MARK: - Practice

    func recordPractice(scenarioID: Int, accuracy: Int) {
        if accuracy > (practiceBest[scenarioID] ?? -1) {
            practiceBest[scenarioID] = accuracy
            save()
        }
    }

    // MARK: - Unlocking

    /// First chapter is always open. Each later chapter unlocks when the
    /// previous chapter's quiz is passed — this enforces a focused path.
    func isChapterUnlocked(_ chapter: Chapter, in chapters: [Chapter]) -> Bool {
        guard let index = chapters.firstIndex(where: { $0.id == chapter.id }) else { return false }
        if index == 0 { return true }
        let previous = chapters[index - 1]
        return quizPassed(previous.id)
    }

    // MARK: - Journal

    func addTrade(_ entry: TradeEntry) {
        trades.insert(entry, at: 0)
        sortTrades()
        save()
    }

    func updateTrade(_ entry: TradeEntry) {
        if let i = trades.firstIndex(where: { $0.id == entry.id }) {
            trades[i] = entry
            sortTrades()
            save()
        }
    }

    func deleteTrade(_ entry: TradeEntry) {
        trades.removeAll { $0.id == entry.id }
        save()
    }

    private func sortTrades() { trades.sort { $0.date > $1.date } }

    var tradeCount: Int { trades.count }

    var winRate: Int {
        guard !trades.isEmpty else { return 0 }
        let wins = trades.filter { $0.outcome == .win }.count
        return Int((Double(wins) / Double(trades.count) * 100).rounded())
    }

    var planAdherence: Int {
        guard !trades.isEmpty else { return 0 }
        let followed = trades.filter { $0.followedPlan }.count
        return Int((Double(followed) / Double(trades.count) * 100).rounded())
    }

    var avgRR: Double {
        guard !trades.isEmpty else { return 0 }
        return trades.map { $0.riskReward }.reduce(0, +) / Double(trades.count)
    }

    // MARK: - Plan

    func savePlan(_ newPlan: TradingPlan) {
        plan = newPlan
        save()
    }

    // MARK: - Backtest Lab

    func addBacktestTrade(_ t: BacktestTrade) {
        backtestTrades.insert(t, at: 0)
        save()
    }

    func deleteBacktestTrade(_ t: BacktestTrade) {
        backtestTrades.removeAll { $0.id == t.id }
        save()
    }

    func clearBacktests() {
        backtestTrades = []
        save()
    }

    var backtestStats: BacktestStats { BacktestStats.compute(backtestTrades) }

    // MARK: - Overall progress

    var completedChapters: Int { quizScores.values.filter { $0 >= AppState.passMark }.count }

    func overallProgress(totalChapters: Int) -> Double {
        guard totalChapters > 0 else { return 0 }
        return Double(completedChapters) / Double(totalChapters)
    }

    // MARK: - Persistence

    private struct Snapshot: Codable {
        var readLessons: [String]
        var quizScores: [Int: Int]
        var practiceBest: [Int: Int]
        var trades: [TradeEntry]?
        var plan: TradingPlan?
        var backtestTrades: [BacktestTrade]?
    }

    private func save() {
        let snap = Snapshot(readLessons: Array(readLessons),
                            quizScores: quizScores,
                            practiceBest: practiceBest,
                            trades: trades,
                            plan: plan,
                            backtestTrades: backtestTrades)
        if let data = try? JSONEncoder().encode(snap) {
            UserDefaults.standard.set(data, forKey: storageKey)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let snap = try? JSONDecoder().decode(Snapshot.self, from: data) else { return }
        readLessons = Set(snap.readLessons)
        quizScores = snap.quizScores
        practiceBest = snap.practiceBest
        trades = snap.trades ?? []
        plan = snap.plan ?? .recommended
        backtestTrades = snap.backtestTrades ?? []
    }

    func resetAll() {
        readLessons = []
        quizScores = [:]
        practiceBest = [:]
        UserDefaults.standard.removeObject(forKey: storageKey)
    }
}
