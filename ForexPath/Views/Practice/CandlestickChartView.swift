import SwiftUI

/// Maps between data coordinates (candle index, price) and view points.
struct ChartGeometry {
    let size: CGSize
    let count: Int
    let priceMin: Double
    let priceMax: Double

    let leftPad: CGFloat = 6
    let rightPad: CGFloat = 48   // room for price axis labels
    let topPad: CGFloat = 10
    let bottomPad: CGFloat = 18

    var plotWidth: CGFloat { max(size.width - leftPad - rightPad, 1) }
    var plotHeight: CGFloat { max(size.height - topPad - bottomPad, 1) }
    var slotWidth: CGFloat { plotWidth / CGFloat(max(count, 1)) }
    var priceSpan: Double { max(priceMax - priceMin, 0.000001) }

    func x(_ index: Double) -> CGFloat { leftPad + (CGFloat(index) + 0.5) * slotWidth }
    func y(_ price: Double) -> CGFloat { topPad + CGFloat((priceMax - price) / priceSpan) * plotHeight }

    func index(atX px: CGFloat) -> Int {
        let raw = Int(((px - leftPad) / slotWidth - 0.5).rounded())
        return min(max(raw, 0), count - 1)
    }
    func price(atY py: CGFloat) -> Double {
        priceMax - Double((py - topPad) / plotHeight) * priceSpan
    }
}

/// An interactive candlestick chart.
/// - In zone mode (default) drag to draw a rectangular `PriceZone`.
/// - In levels mode (`showLevels`) drag the Stop / Target lines to plan a trade;
///   a live risk-to-reward readout is shown.
struct CandlestickChartView: View {
    enum LineKind { case stop, target }

    let candles: [Candle]
    let priceMin: Double
    let priceMax: Double
    @Binding var userZone: PriceZone?
    var solutionZone: PriceZone? = nil
    var interactive: Bool = true

    // Trade-planning (R:R) overlay
    var showLevels: Bool = false
    var entryPrice: Double? = nil
    var stopPrice: Binding<Double?> = .constant(nil)
    var targetPrice: Binding<Double?> = .constant(nil)

    @State private var dragStart: CGPoint? = nil
    @State private var dragCurrent: CGPoint? = nil
    @State private var draggingLine: LineKind? = nil

    var body: some View {
        GeometryReader { geo in
            let g = ChartGeometry(size: geo.size, count: candles.count,
                                  priceMin: priceMin, priceMax: priceMax)
            Canvas { ctx, _ in
                drawGrid(ctx, g)
                drawCandles(ctx, g)
                if let z = userZone {
                    drawZone(ctx, g, zone: z, color: Theme.accent, label: "You", extend: false)
                }
                if let live = liveRect() {
                    ctx.fill(Path(live), with: .color(Theme.accent.opacity(0.15)))
                    ctx.stroke(Path(live), with: .color(Theme.accent), lineWidth: 1.5)
                }
                if let sol = solutionZone {
                    drawZone(ctx, g, zone: sol, color: Theme.bull, label: "Correct", extend: true)
                }
                if showLevels { drawLevels(ctx, g) }
            }
            .background(Theme.bg)
            .contentShape(Rectangle())
            .gesture(interactive ? dragGesture(g) : nil)
        }
    }

    // MARK: - Drawing

    private func drawGrid(_ ctx: GraphicsContext, _ g: ChartGeometry) {
        let lines = 5
        for i in 0...lines {
            let price = g.priceMax - (g.priceSpan / Double(lines)) * Double(i)
            let yy = g.y(price)
            var path = Path()
            path.move(to: CGPoint(x: g.leftPad, y: yy))
            path.addLine(to: CGPoint(x: g.size.width - g.rightPad, y: yy))
            ctx.stroke(path, with: .color(Theme.gridLine), lineWidth: 1)
            ctx.draw(Text(String(format: "%.4f", price))
                        .font(.system(size: 9))
                        .foregroundColor(Theme.textSecondary),
                     at: CGPoint(x: g.size.width - g.rightPad + 4, y: yy), anchor: .leading)
        }
    }

    private func drawCandles(_ ctx: GraphicsContext, _ g: ChartGeometry) {
        let bodyW = g.slotWidth * 0.6
        for candle in candles {
            let cx = g.x(Double(candle.id))
            let color = candle.isBull ? Theme.bull : Theme.bear

            var wick = Path()
            wick.move(to: CGPoint(x: cx, y: g.y(candle.high)))
            wick.addLine(to: CGPoint(x: cx, y: g.y(candle.low)))
            ctx.stroke(wick, with: .color(color), lineWidth: 1)

            let top = g.y(max(candle.open, candle.close))
            let bottom = g.y(min(candle.open, candle.close))
            let rect = CGRect(x: cx - bodyW / 2, y: top,
                              width: bodyW, height: max(bottom - top, 1))
            ctx.fill(Path(roundedRect: rect, cornerRadius: 1), with: .color(color))
        }
    }

    private func drawZone(_ ctx: GraphicsContext, _ g: ChartGeometry,
                          zone: PriceZone, color: Color, label: String, extend: Bool) {
        let left = g.x(Double(zone.startIndex)) - g.slotWidth / 2
        let right = extend ? (g.size.width - g.rightPad)
                           : g.x(Double(zone.endIndex)) + g.slotWidth / 2
        let top = g.y(zone.priceHigh)
        let bottom = g.y(zone.priceLow)
        let rect = CGRect(x: left, y: top, width: max(right - left, 2), height: max(bottom - top, 2))

        ctx.fill(Path(rect), with: .color(color.opacity(0.16)))
        ctx.stroke(Path(rect), with: .color(color), style: StrokeStyle(lineWidth: 1.5,
                    dash: extend ? [5, 3] : []))
        ctx.draw(Text(label).font(.system(size: 9, weight: .bold)).foregroundColor(color),
                 at: CGPoint(x: left + 4, y: top - 7), anchor: .leading)
    }

    private func drawLevels(_ ctx: GraphicsContext, _ g: ChartGeometry) {
        func hline(_ price: Double, _ color: Color, _ label: String, dashed: Bool = false) {
            let yy = g.y(price)
            var path = Path()
            path.move(to: CGPoint(x: g.leftPad, y: yy))
            path.addLine(to: CGPoint(x: g.size.width - g.rightPad, y: yy))
            ctx.stroke(path, with: .color(color),
                       style: StrokeStyle(lineWidth: 2, dash: dashed ? [4, 3] : []))
            ctx.draw(Text(label).font(.system(size: 9, weight: .bold)).foregroundColor(color),
                     at: CGPoint(x: g.leftPad + 4, y: yy - 7), anchor: .leading)
        }
        if let e = entryPrice { hline(e, Theme.textSecondary, "Entry", dashed: true) }
        if let s = stopPrice.wrappedValue { hline(s, Theme.bear, "SL ◀ drag") }
        if let t = targetPrice.wrappedValue { hline(t, Theme.bull, "TP ◀ drag") }

        if let e = entryPrice, let s = stopPrice.wrappedValue, let t = targetPrice.wrappedValue {
            let risk = abs(e - s)
            if risk > 0 {
                let rr = abs(t - e) / risk
                ctx.draw(Text(String(format: "R:R  1 : %.1f", rr))
                            .font(.system(size: 13, weight: .heavy))
                            .foregroundColor(rr >= 2 ? Theme.bull : Theme.gold),
                         at: CGPoint(x: g.leftPad + 6, y: g.topPad + 10), anchor: .leading)
            }
        }
    }

    // MARK: - Interaction

    private func liveRect() -> CGRect? {
        guard !showLevels, let s = dragStart, let c = dragCurrent else { return nil }
        return CGRect(x: min(s.x, c.x), y: min(s.y, c.y),
                      width: abs(s.x - c.x), height: abs(s.y - c.y))
    }

    private func clampPrice(_ p: Double) -> Double {
        let c = min(max(p, priceMin), priceMax)
        return (c * 10000).rounded() / 10000
    }

    private func nearestLine(toY py: CGFloat, _ g: ChartGeometry) -> LineKind? {
        var best: (LineKind, CGFloat)? = nil
        if let s = stopPrice.wrappedValue {
            best = (.stop, abs(g.y(s) - py))
        }
        if let t = targetPrice.wrappedValue {
            let d = abs(g.y(t) - py)
            if best == nil || d < best!.1 { best = (.target, d) }
        }
        return best?.0
    }

    private func dragGesture(_ g: ChartGeometry) -> some Gesture {
        DragGesture(minimumDistance: 2)
            .onChanged { value in
                if showLevels {
                    if draggingLine == nil {
                        draggingLine = nearestLine(toY: value.startLocation.y, g)
                    }
                    guard let line = draggingLine else { return }
                    let p = clampPrice(g.price(atY: value.location.y))
                    switch line {
                    case .stop: stopPrice.wrappedValue = p
                    case .target: targetPrice.wrappedValue = p
                    }
                } else {
                    dragStart = value.startLocation
                    dragCurrent = value.location
                }
            }
            .onEnded { value in
                if showLevels {
                    draggingLine = nil
                    return
                }
                let s = value.startLocation
                let e = value.location
                let i0 = g.index(atX: min(s.x, e.x))
                let i1 = g.index(atX: max(s.x, e.x))
                let pHigh = g.price(atY: min(s.y, e.y))
                let pLow = g.price(atY: max(s.y, e.y))
                userZone = PriceZone(startIndex: i0, endIndex: max(i1, i0),
                                     priceLow: pLow, priceHigh: pHigh)
                dragStart = nil
                dragCurrent = nil
            }
    }
}
