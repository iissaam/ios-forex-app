import Foundation

/// Direction of a logged trade.
enum TradeDirection: String, Codable, CaseIterable, Identifiable {
    case long = "Long"
    case short = "Short"
    var id: String { rawValue }
    var icon: String { self == .long ? "arrow.up.right" : "arrow.down.right" }
}

/// Result of a logged trade.
enum TradeOutcome: String, Codable, CaseIterable, Identifiable {
    case win = "Win"
    case loss = "Loss"
    case breakeven = "Break-even"
    var id: String { rawValue }
}

/// One journaled trade. The point of the journal (Chapter 8) is to grade your
/// PROCESS — `followedPlan` matters as much as the outcome.
struct TradeEntry: Identifiable, Codable {
    var id = UUID()
    var date: Date = Date()
    var pair: String = "EUR/USD"
    var direction: TradeDirection = .long
    var setup: String = ""
    var riskReward: Double = 2.0
    var outcome: TradeOutcome = .win
    var followedPlan: Bool = true
    var notes: String = ""
}

/// The user's one-page trading plan (Chapter 8). Read before every session.
struct TradingPlan: Codable {
    var pairs: String
    var timeframes: String
    var entrySetup: String
    var stopRule: String
    var targetRule: String
    var riskPerTrade: String
    var maxTradesPerDay: String
    var maxLossPerDay: String
    var sessions: String

    static let recommended = TradingPlan(
        pairs: "EUR/USD",
        timeframes: "Bias on 4H · entries on 15M",
        entrySetup: "Long/short a fresh order block in discount/premium after a liquidity sweep, confirmed by a lower-timeframe CHoCH.",
        stopRule: "Just beyond the order block / sweep wick. Never widen it.",
        targetRule: "Next opposing liquidity or structure level. Minimum 1:2 R:R.",
        riskPerTrade: "1% of account",
        maxTradesPerDay: "2",
        maxLossPerDay: "2% — stop trading after 2 losses",
        sessions: "London & New York opens only"
    )
}
