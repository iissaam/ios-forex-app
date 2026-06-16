import SwiftUI

/// The Backtest Lab — lets the user actually DO the validation step Chapter 6
/// teaches: log back-/forward-test trades in R, and see expectancy, profit factor,
/// max drawdown and an equity curve computed automatically.
struct BacktestView: View {
    @EnvironmentObject var appState: AppState
    @State private var showingAdd = false
    @State private var tradeToDelete: BacktestTrade? = nil
    @State private var showClearConfirm = false

    private var stats: BacktestStats { appState.backtestStats }
    private let target = 100

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                intro
                if stats.count > 0 {
                    statsCard
                    if stats.equityCurve.count > 1 { equityCard }
                    verdictCard
                    tradeList
                    clearButton
                } else {
                    emptyState
                }
            }
            .padding(16)
        }
        .screenBackground()
        .navigationTitle("Backtest Lab")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button { showingAdd = true } label: {
                    Image(systemName: "plus.circle.fill").foregroundStyle(Theme.accent)
                }
            }
        }
        .sheet(isPresented: $showingAdd) { AddBacktestTradeView() }
        .confirmationDialog("Delete this trade?", isPresented: Binding(
            get: { tradeToDelete != nil },
            set: { if !$0 { tradeToDelete = nil } }
        ), titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                if let t = tradeToDelete { appState.deleteBacktestTrade(t) }
                tradeToDelete = nil
            }
            Button("Cancel", role: .cancel) { tradeToDelete = nil }
        }
        .alert("Clear all backtest trades?", isPresented: $showClearConfirm) {
            Button("Cancel", role: .cancel) {}
            Button("Clear", role: .destructive) { appState.clearBacktests() }
        } message: {
            Text("This permanently removes every logged backtest trade.")
        }
    }

    private var intro: some View {
        Card {
            VStack(alignment: .leading, spacing: 6) {
                Label("Prove your edge", systemImage: "testtube.2")
                    .font(.headline).foregroundStyle(Theme.textPrimary)
                Text("Before risking real money (Chapter 6), test your rules over many trades. Log each test trade as an R-multiple — a full stop loss is −1R, a 1:2 winner is +2R. The lab computes your expectancy, profit factor and worst drawdown so you KNOW if the edge is real.")
                    .font(.caption).foregroundStyle(Theme.textSecondary)
            }
        }
    }

    private var statsCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    Text("\(stats.count) trades logged")
                        .font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                    Spacer()
                    Text("target \(target)")
                        .font(.caption).foregroundStyle(Theme.textSecondary)
                }
                ProgressView(value: Double(min(stats.count, target)), total: Double(target))
                    .tint(Theme.accent)

                let cols = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
                LazyVGrid(columns: cols, spacing: 12) {
                    metric("Expectancy", String(format: "%+.2fR", stats.expectancyR),
                           stats.expectancyR > 0 ? Theme.bull : Theme.bear)
                    metric("Win rate", "\(stats.winRate)%", Theme.accent)
                    metric("Profit factor", profitFactorText, stats.profitFactor >= 1 ? Theme.bull : Theme.bear)
                    metric("Avg win", String(format: "+%.2fR", stats.avgWinR), Theme.bull)
                    metric("Avg loss", String(format: "%.2fR", stats.avgLossR), Theme.bear)
                    metric("Max DD", String(format: "%.1fR", stats.maxDrawdownR), Theme.gold)
                }
            }
        }
    }

    private var profitFactorText: String {
        stats.profitFactor.isInfinite ? "∞" : String(format: "%.2f", stats.profitFactor)
    }

    private var equityCard: some View {
        Card {
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Label("Equity curve (R)", systemImage: "chart.xyaxis.line")
                        .font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                    Spacer()
                    Text(String(format: "%+.1fR total", stats.totalR))
                        .font(.caption.bold())
                        .foregroundStyle(stats.totalR >= 0 ? Theme.bull : Theme.bear)
                }
                EquityCurveView(points: stats.equityCurve)
                    .frame(height: 130)
            }
        }
    }

    private var verdictCard: some View {
        Card {
            HStack(alignment: .top, spacing: 8) {
                Image(systemName: stats.expectancyR > 0.1 && stats.count >= 20
                      ? "checkmark.seal.fill" : "exclamationmark.triangle.fill")
                    .foregroundStyle(stats.expectancyR > 0.1 && stats.count >= 20 ? Theme.bull : Theme.gold)
                Text(stats.verdict)
                    .font(.caption).foregroundStyle(Theme.textSecondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }

    private var tradeList: some View {
        Card {
            VStack(alignment: .leading, spacing: 10) {
                Text("Logged trades").font(.subheadline.bold()).foregroundStyle(Theme.textPrimary)
                ForEach(appState.backtestTrades) { t in
                    Button { tradeToDelete = t } label: {
                        HStack(spacing: 10) {
                            Image(systemName: t.direction.icon)
                                .font(.caption)
                                .foregroundStyle(t.direction == .long ? Theme.bull : Theme.bear)
                            Text(t.direction.rawValue).font(.caption).foregroundStyle(Theme.textSecondary)
                            if !t.note.isEmpty {
                                Text("· \(t.note)").font(.caption2).foregroundStyle(Theme.textSecondary).lineLimit(1)
                            }
                            Spacer()
                            Text(String(format: "%+.2fR", t.rMultiple))
                                .font(.subheadline.bold())
                                .foregroundStyle(t.rMultiple > 0 ? Theme.bull : (t.rMultiple < 0 ? Theme.bear : Theme.textSecondary))
                        }
                        .padding(.vertical, 4)
                    }
                    .buttonStyle(.plain)
                    Divider().overlay(Theme.cardBorder)
                }
                Text("Tap a trade to delete it.")
                    .font(.caption2).foregroundStyle(Theme.textSecondary)
            }
        }
    }

    private var clearButton: some View {
        Button(role: .destructive) { showClearConfirm = true } label: {
            Label("Clear all", systemImage: "trash")
                .font(.caption.weight(.semibold))
                .frame(maxWidth: .infinity).padding(.vertical, 10)
                .background(Theme.bear.opacity(0.15)).foregroundStyle(Theme.bear)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        }
    }

    private var emptyState: some View {
        Card {
            VStack(spacing: 10) {
                Image(systemName: "testtube.2").font(.largeTitle).foregroundStyle(Theme.textSecondary)
                Text("No backtest trades yet").font(.headline).foregroundStyle(Theme.textPrimary)
                Text("Tap + to log your first test trade. Scroll back on a real chart, apply your exact rules forward bar-by-bar, and record each result in R. Aim for 100+ to know if your edge is real.")
                    .font(.caption).multilineTextAlignment(.center).foregroundStyle(Theme.textSecondary)
            }
            .frame(maxWidth: .infinity).padding(.vertical, 12)
        }
    }

    private func metric(_ label: String, _ value: String, _ color: Color) -> some View {
        VStack(spacing: 3) {
            Text(value).font(.subheadline.bold()).foregroundStyle(color).minimumScaleFactor(0.6).lineLimit(1)
            Text(label).font(.caption2).foregroundStyle(Theme.textSecondary)
        }
        .frame(maxWidth: .infinity).padding(.vertical, 8)
        .background(Theme.bg).clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
    }
}

/// A simple cumulative-R equity line with a zero baseline.
private struct EquityCurveView: View {
    let points: [Double]

    var body: some View {
        Canvas { ctx, size in
            let w = size.width, h = size.height
            let lo = min(points.min() ?? 0, 0)
            let hi = max(points.max() ?? 0, 0)
            let span = max(hi - lo, 0.0001)
            func x(_ i: Int) -> CGFloat { points.count <= 1 ? 0 : CGFloat(i) / CGFloat(points.count - 1) * w }
            func y(_ v: Double) -> CGFloat { h - CGFloat((v - lo) / span) * h }

            let zeroY = y(0)
            var base = Path()
            base.move(to: CGPoint(x: 0, y: zeroY))
            base.addLine(to: CGPoint(x: w, y: zeroY))
            ctx.stroke(base, with: .color(Theme.gridLine), style: StrokeStyle(lineWidth: 1, dash: [4, 3]))

            guard points.count > 1 else { return }
            var line = Path()
            line.move(to: CGPoint(x: x(0), y: y(points[0])))
            for i in 1..<points.count { line.addLine(to: CGPoint(x: x(i), y: y(points[i]))) }
            let up = (points.last ?? 0) >= 0
            ctx.stroke(line, with: .color(up ? Theme.bull : Theme.bear), lineWidth: 2)
        }
    }
}

#Preview {
    NavigationStack { BacktestView().environmentObject(AppState()) }
}
