import Foundation
import SwiftUI

/// A single OHLC candle.
struct Candle: Identifiable {
    let id: Int
    let open: Double
    let high: Double
    let low: Double
    let close: Double

    var isBull: Bool { close >= open }

    init(_ id: Int, _ open: Double, _ high: Double, _ low: Double, _ close: Double) {
        self.id = id
        self.open = open
        self.high = high
        self.low = low
        self.close = close
    }
}

/// Directional bias the user can choose in a practice scenario.
enum Bias: String, CaseIterable, Identifiable {
    case long = "Long"
    case short = "Short"
    case noTrade = "No Trade"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .long: return "arrow.up.right"
        case .short: return "arrow.down.right"
        case .noTrade: return "hand.raised"
        }
    }

    var color: Color {
        switch self {
        case .long: return Theme.bull
        case .short: return Theme.bear
        case .noTrade: return Theme.textSecondary
        }
    }
}

/// A rectangular zone described in data coordinates:
/// a candle-index range (x) and a price range (y).
struct PriceZone {
    var startIndex: Int
    var endIndex: Int
    var priceLow: Double
    var priceHigh: Double

    var midPrice: Double { (priceLow + priceHigh) / 2 }
    var midIndex: Double { Double(startIndex + endIndex) / 2 }
}

/// One interactive practice exercise.
struct PracticeScenario: Identifiable {
    let id: Int
    let title: String
    let concept: String          // e.g. "Order Block (SMC)"
    let relatedChapter: Int      // chapter id this practices
    let pair: String             // e.g. "EUR/USD"
    let timeframe: String        // e.g. "H1"
    let task: String             // what the user must do
    let candles: [Candle]
    let correctZone: PriceZone
    let correctBias: Bias
    let zoneLabel: String        // human label of the zone, e.g. "bullish order block"
    let modelAnswer: String      // the full explanation of the right read
    var requiresZone: Bool = true // false for "no-trade" / discipline drills

    // Convenience price bounds for charting.
    var minPrice: Double { candles.map(\.low).min() ?? 0 }
    var maxPrice: Double { candles.map(\.high).max() ?? 1 }
}
