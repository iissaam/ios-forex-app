import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

/// Central place for colors and reusable styles so the whole app stays consistent.
enum Theme {
    static let bull = Color(red: 0.13, green: 0.78, blue: 0.45)   // green candle / correct
    static let bear = Color(red: 0.93, green: 0.27, blue: 0.32)   // red candle / wrong
    static let accent = Color(red: 0.00, green: 0.78, blue: 0.95) // cyan accent
    static let gold = Color(red: 0.98, green: 0.78, blue: 0.20)

    static let bg = Color(red: 0.06, green: 0.07, blue: 0.10)
    static let card = Color(red: 0.11, green: 0.12, blue: 0.16)
    static let cardBorder = Color.white.opacity(0.08)
    static let gridLine = Color.white.opacity(0.06)

    static let textPrimary = Color.white
    static let textSecondary = Color.white.opacity(0.62)

    /// Accent gradient used on hero cards.
    static let heroGradient = LinearGradient(
        colors: [Color(red: 0.06, green: 0.30, blue: 0.42),
                 Color(red: 0.10, green: 0.13, blue: 0.20)],
        startPoint: .topLeading, endPoint: .bottomTrailing)
}

/// Lightweight haptic feedback wrapper (no-op where UIKit is unavailable).
enum Haptics {
    static func success() {
        #if canImport(UIKit)
        UINotificationFeedbackGenerator().notificationOccurred(.success)
        #endif
    }
    static func error() {
        #if canImport(UIKit)
        UINotificationFeedbackGenerator().notificationOccurred(.error)
        #endif
    }
    static func tap() {
        #if canImport(UIKit)
        UIImpactFeedbackGenerator(style: .light).impactOccurred()
        #endif
    }
}

/// A simple rounded card container used across the app.
struct Card<Content: View>: View {
    var padding: CGFloat = 16
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.card)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(Theme.cardBorder, lineWidth: 1)
            )
    }
}

/// Pill-style tag for concepts / categories.
struct Tag: View {
    let text: String
    var color: Color = Theme.accent

    var body: some View {
        Text(text)
            .font(.caption2.weight(.semibold))
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(color.opacity(0.18))
            .foregroundStyle(color)
            .clipShape(Capsule())
    }
}

extension View {
    /// Standard screen background.
    func screenBackground() -> some View {
        self.background(Theme.bg.ignoresSafeArea())
    }
}
