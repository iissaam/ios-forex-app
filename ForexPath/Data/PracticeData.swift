import Foundation

/// Interactive practice scenarios, aligned to the real-world curriculum
/// (trend-following + support/resistance + risk-to-reward). Each has hand-crafted
/// OHLC data with a clear pattern, the "correct" zone (in candle-index + price
/// coordinates), the correct bias, and a model answer. The feedback engine compares
/// the user's drawn zone, chosen bias and (optionally) SL/TP against these.
enum PracticeData {

    static let scenarios: [PracticeScenario] = [
        readTheTrend, supportZone, buyThePullback, falseBreakdown, sellTheRejection,
        trendPullbackLong, trendChange, trendPullbackShort, trendContinuation,
        noTradeRange, resistanceZone, falseBreakout
    ]

    static func scenario(withID id: Int) -> PracticeScenario? {
        scenarios.first { $0.id == id }
    }

    // MARK: - 1. Read the Trend

    static let readTheTrend = PracticeScenario(
        id: 1,
        title: "Read the Trend",
        concept: "Trend",
        relatedChapter: 3,
        pair: "EUR/USD",
        timeframe: "1H",
        task: "This market is trending. Draw a box around the most recent higher-low (the pullback you'd buy from to join the trend), then choose your bias.",
        candles: [
            Candle(0, 1.0800, 1.0812, 1.0798, 1.0810),
            Candle(1, 1.0810, 1.0822, 1.0806, 1.0820),
            Candle(2, 1.0820, 1.0832, 1.0816, 1.0828),
            Candle(3, 1.0828, 1.0835, 1.0822, 1.0825),
            Candle(4, 1.0825, 1.0840, 1.0823, 1.0838),
            Candle(5, 1.0838, 1.0845, 1.0834, 1.0842),
            Candle(6, 1.0842, 1.0844, 1.0830, 1.0832),
            Candle(7, 1.0832, 1.0834, 1.0820, 1.0823),
            Candle(8, 1.0823, 1.0830, 1.0819, 1.0828),
            Candle(9, 1.0828, 1.0842, 1.0826, 1.0840),
            Candle(10, 1.0840, 1.0855, 1.0838, 1.0852),
            Candle(11, 1.0852, 1.0866, 1.0850, 1.0863),
            Candle(12, 1.0863, 1.0872, 1.0860, 1.0870),
            Candle(13, 1.0870, 1.0882, 1.0867, 1.0879),
            Candle(14, 1.0879, 1.0885, 1.0875, 1.0881),
            Candle(15, 1.0881, 1.0883, 1.0868, 1.0870),
            Candle(16, 1.0870, 1.0872, 1.0858, 1.0860),
            Candle(17, 1.0860, 1.0863, 1.0851, 1.0854),
            Candle(18, 1.0854, 1.0862, 1.0852, 1.0860),
            Candle(19, 1.0860, 1.0875, 1.0858, 1.0872),
            Candle(20, 1.0872, 1.0888, 1.0870, 1.0885),
            Candle(21, 1.0885, 1.0898, 1.0883, 1.0895),
            Candle(22, 1.0895, 1.0905, 1.0892, 1.0902),
            Candle(23, 1.0902, 1.0912, 1.0900, 1.0910),
            Candle(24, 1.0910, 1.0920, 1.0907, 1.0917),
            Candle(25, 1.0917, 1.0925, 1.0914, 1.0922)
        ],
        correctZone: PriceZone(startIndex: 15, endIndex: 18, priceLow: 1.0851, priceHigh: 1.0864),
        correctBias: .long,
        zoneLabel: "most recent higher-low pullback",
        modelAnswer: """
        The chart prints higher highs and higher lows — a clean uptrend — so the bias is LONG and you trade WITH it.

        The most recent higher-low formed around 1.0851–1.0864 (candles 15–18), where price pulled back and then resumed upward. In a trend you buy these pullbacks rather than chasing the highs: it gives a better price and a tighter stop (just below the higher-low). The fact it held above the prior low (~1.0819) confirms the uptrend is intact.

        Don't look for shorts here — fighting a clean trend is a low-probability trade.
        """
    )

    // MARK: - 2. Support Zone

    static let supportZone = PracticeScenario(
        id: 2,
        title: "Find the Support",
        concept: "Key Levels",
        relatedChapter: 3,
        pair: "GBP/USD",
        timeframe: "1H",
        task: "Price has reacted from the same area several times. Draw a box around the support ZONE you would look to buy from, then choose your bias.",
        candles: [
            Candle(0, 1.1030, 1.1034, 1.1022, 1.1024),
            Candle(1, 1.1024, 1.1026, 1.1010, 1.1012),
            Candle(2, 1.1012, 1.1014, 1.1002, 1.1005),
            Candle(3, 1.1005, 1.1008, 1.0998, 1.1003),
            Candle(4, 1.1003, 1.1018, 1.1001, 1.1015),
            Candle(5, 1.1015, 1.1028, 1.1013, 1.1025),
            Candle(6, 1.1025, 1.1035, 1.1023, 1.1030),
            Candle(7, 1.1030, 1.1033, 1.1020, 1.1022),
            Candle(8, 1.1022, 1.1024, 1.1012, 1.1014),
            Candle(9, 1.1014, 1.1016, 1.1004, 1.1006),
            Candle(10, 1.1006, 1.1009, 1.0999, 1.1002),
            Candle(11, 1.1002, 1.1015, 1.1000, 1.1012),
            Candle(12, 1.1012, 1.1024, 1.1010, 1.1021),
            Candle(13, 1.1021, 1.1030, 1.1018, 1.1027),
            Candle(14, 1.1027, 1.1032, 1.1024, 1.1026),
            Candle(15, 1.1026, 1.1028, 1.1016, 1.1018),
            Candle(16, 1.1018, 1.1020, 1.1008, 1.1010),
            Candle(17, 1.1010, 1.1012, 1.1001, 1.1004),
            Candle(18, 1.1004, 1.1007, 1.0997, 1.1002),
            Candle(19, 1.1002, 1.1016, 1.1000, 1.1014),
            Candle(20, 1.1014, 1.1026, 1.1012, 1.1023),
            Candle(21, 1.1023, 1.1034, 1.1021, 1.1031),
            Candle(22, 1.1031, 1.1040, 1.1029, 1.1038),
            Candle(23, 1.1038, 1.1046, 1.1036, 1.1044)
        ],
        correctZone: PriceZone(startIndex: 2, endIndex: 18, priceLow: 1.0997, priceHigh: 1.1006),
        correctBias: .long,
        zoneLabel: "support zone",
        modelAnswer: """
        Price tagged the same area three times — roughly 1.0997–1.1006 (candles 3, 10 and 18) — and bounced each time. That repeated rejection defines a SUPPORT ZONE; draw it as a small box, not a single line.

        Buyers keep defending it, so the bias from this zone is LONG: you wait for price to return to the box and look for a bullish reaction before entering, with a stop just below the zone (the price that proves support has failed).

        A level tested several times is far stronger than one touched once.
        """
    )

    // MARK: - 3. Buy the Pullback

    static let buyThePullback = PracticeScenario(
        id: 3,
        title: "Buy the Pullback",
        concept: "Trend-Following",
        relatedChapter: 4,
        pair: "GBP/USD",
        timeframe: "1H",
        task: "Buyers stepped in hard and flipped the market into an uptrend. Draw a box around the support/demand zone the rally launched from (and that price later pulled back to), then choose your bias.",
        candles: [
            Candle(0, 1.2520, 1.2524, 1.2510, 1.2512),
            Candle(1, 1.2512, 1.2515, 1.2500, 1.2503),
            Candle(2, 1.2503, 1.2506, 1.2492, 1.2495),
            Candle(3, 1.2495, 1.2498, 1.2486, 1.2490),
            Candle(4, 1.2490, 1.2492, 1.2480, 1.2483),
            Candle(5, 1.2483, 1.2510, 1.2482, 1.2508),
            Candle(6, 1.2508, 1.2532, 1.2506, 1.2530),
            Candle(7, 1.2530, 1.2548, 1.2528, 1.2545),
            Candle(8, 1.2545, 1.2556, 1.2542, 1.2553),
            Candle(9, 1.2553, 1.2560, 1.2548, 1.2550),
            Candle(10, 1.2550, 1.2552, 1.2538, 1.2540),
            Candle(11, 1.2540, 1.2542, 1.2525, 1.2528),
            Candle(12, 1.2528, 1.2530, 1.2514, 1.2516),
            Candle(13, 1.2516, 1.2519, 1.2505, 1.2508),
            Candle(14, 1.2508, 1.2512, 1.2496, 1.2500),
            Candle(15, 1.2500, 1.2505, 1.2488, 1.2502),
            Candle(16, 1.2502, 1.2520, 1.2500, 1.2518),
            Candle(17, 1.2518, 1.2535, 1.2516, 1.2532),
            Candle(18, 1.2532, 1.2548, 1.2530, 1.2545),
            Candle(19, 1.2545, 1.2562, 1.2543, 1.2560),
            Candle(20, 1.2560, 1.2575, 1.2558, 1.2572),
            Candle(21, 1.2572, 1.2585, 1.2570, 1.2582),
            Candle(22, 1.2582, 1.2592, 1.2579, 1.2588),
            Candle(23, 1.2588, 1.2600, 1.2586, 1.2597)
        ],
        correctZone: PriceZone(startIndex: 4, endIndex: 5, priceLow: 1.2480, priceHigh: 1.2491),
        correctBias: .long,
        zoneLabel: "support / demand zone the rally launched from",
        modelAnswer: """
        Around 1.2480–1.2491 (candles 4–5) buyers absorbed the selling and launched an impulsive rally that flipped the market into an uptrend. That base is your support/demand zone.

        Later, price pulled back into that zone (around candles 14–15) and reacted upward — a textbook trend-pullback entry: you buy the trend at a good price, stop just below 1.2480, and ride the continuation. Bias: LONG.

        Note you don't chase the rally — you wait for the pullback to your zone and buy there.
        """
    )

    // MARK: - 4. False Breakdown

    static let falseBreakdown = PracticeScenario(
        id: 4,
        title: "Spot the False Breakdown",
        concept: "Key Levels",
        relatedChapter: 3,
        pair: "EUR/USD",
        timeframe: "15M",
        task: "Price built a floor, dipped below it to shake out sellers, then reversed hard. Draw a box around the support zone where it reversed, then choose your bias.",
        candles: [
            Candle(0, 1.0700, 1.0704, 1.0690, 1.0692),
            Candle(1, 1.0692, 1.0695, 1.0678, 1.0680),
            Candle(2, 1.0680, 1.0683, 1.0666, 1.0668),
            Candle(3, 1.0668, 1.0671, 1.0652, 1.0655),
            Candle(4, 1.0655, 1.0670, 1.0653, 1.0668),
            Candle(5, 1.0668, 1.0685, 1.0666, 1.0682),
            Candle(6, 1.0682, 1.0695, 1.0680, 1.0690),
            Candle(7, 1.0690, 1.0693, 1.0676, 1.0678),
            Candle(8, 1.0678, 1.0681, 1.0664, 1.0666),
            Candle(9, 1.0666, 1.0669, 1.0653, 1.0656),
            Candle(10, 1.0656, 1.0668, 1.0654, 1.0665),
            Candle(11, 1.0665, 1.0670, 1.0658, 1.0660),
            Candle(12, 1.0660, 1.0662, 1.0645, 1.0648),
            Candle(13, 1.0648, 1.0672, 1.0644, 1.0670),
            Candle(14, 1.0670, 1.0690, 1.0668, 1.0688),
            Candle(15, 1.0688, 1.0702, 1.0686, 1.0700),
            Candle(16, 1.0700, 1.0712, 1.0698, 1.0709),
            Candle(17, 1.0709, 1.0715, 1.0700, 1.0703),
            Candle(18, 1.0703, 1.0706, 1.0692, 1.0695),
            Candle(19, 1.0695, 1.0710, 1.0693, 1.0707),
            Candle(20, 1.0707, 1.0722, 1.0705, 1.0719),
            Candle(21, 1.0719, 1.0732, 1.0717, 1.0729),
            Candle(22, 1.0729, 1.0742, 1.0727, 1.0739),
            Candle(23, 1.0739, 1.0750, 1.0737, 1.0747)
        ],
        correctZone: PriceZone(startIndex: 11, endIndex: 13, priceLow: 1.0645, priceHigh: 1.0661),
        correctBias: .long,
        zoneLabel: "support zone of the false breakdown",
        modelAnswer: """
        Price formed a floor near 1.0652–1.0655 (candles 3 and 9). Candle 12 briefly dipped BELOW it to 1.0645 — a false breakdown that shook out sellers who shorted the "break" — and candle 13 immediately reversed back up. The support held.

        The reversal zone is roughly 1.0645–1.0661 (candles 11–13). Bias: LONG. You don't sell the breakdown the crowd chased; you buy the reclaim once price snaps back above the floor, with a stop just below the false-break low (1.0645).
        """
    )

    // MARK: - 5. Sell the Rejection

    static let sellTheRejection = PracticeScenario(
        id: 5,
        title: "Sell the Rejection",
        concept: "Key Levels",
        relatedChapter: 3,
        pair: "USD/CAD",
        timeframe: "1H",
        task: "Price pushed up into a ceiling, briefly poked above it, then got rejected and rolled over. Draw a box around the resistance zone it reversed from, then choose your bias.",
        candles: [
            Candle(0, 1.3300, 1.3315, 1.3298, 1.3312),
            Candle(1, 1.3312, 1.3328, 1.3310, 1.3325),
            Candle(2, 1.3325, 1.3340, 1.3322, 1.3337),
            Candle(3, 1.3337, 1.3350, 1.3334, 1.3347),
            Candle(4, 1.3347, 1.3360, 1.3344, 1.3356),
            Candle(5, 1.3356, 1.3362, 1.3348, 1.3350),
            Candle(6, 1.3350, 1.3358, 1.3344, 1.3354),
            Candle(7, 1.3354, 1.3372, 1.3352, 1.3369),
            Candle(8, 1.3369, 1.3375, 1.3366, 1.3372),
            Candle(9, 1.3372, 1.3374, 1.3352, 1.3354),
            Candle(10, 1.3354, 1.3356, 1.3336, 1.3338),
            Candle(11, 1.3338, 1.3340, 1.3322, 1.3325),
            Candle(12, 1.3325, 1.3338, 1.3323, 1.3335),
            Candle(13, 1.3335, 1.3352, 1.3333, 1.3349),
            Candle(14, 1.3349, 1.3368, 1.3347, 1.3352),
            Candle(15, 1.3352, 1.3354, 1.3334, 1.3337),
            Candle(16, 1.3337, 1.3340, 1.3320, 1.3323),
            Candle(17, 1.3323, 1.3326, 1.3306, 1.3309),
            Candle(18, 1.3309, 1.3312, 1.3294, 1.3297),
            Candle(19, 1.3297, 1.3300, 1.3282, 1.3285),
            Candle(20, 1.3285, 1.3288, 1.3270, 1.3273),
            Candle(21, 1.3273, 1.3276, 1.3258, 1.3261),
            Candle(22, 1.3261, 1.3264, 1.3248, 1.3251),
            Candle(23, 1.3251, 1.3254, 1.3236, 1.3239)
        ],
        correctZone: PriceZone(startIndex: 7, endIndex: 8, priceLow: 1.3366, priceHigh: 1.3375),
        correctBias: .short,
        zoneLabel: "resistance zone",
        modelAnswer: """
        Price ran up into resistance near 1.3360, poked above to 1.3375 (candles 7–8), and was rejected — then rolled over into a downtrend of lower highs and lower lows. That ceiling, ~1.3366–1.3375, is your resistance zone.

        When price later pulled back UP into it (around candle 14) it rejected again and continued lower. Bias: SHORT — you sell the rally into resistance, stop just above 1.3375, targeting the lows below. Sell into resistance; never buy into it.
        """
    )

    // MARK: - 6. Trend Pullback (Long)

    static let trendPullbackLong = PracticeScenario(
        id: 6,
        title: "Trend Pullback — Long",
        concept: "Trend-Following",
        relatedChapter: 4,
        pair: "EUR/USD",
        timeframe: "15M",
        task: "Momentum pushed price up fast, then it pulled back before continuing. Draw a box around the pullback zone you'd buy from to join the uptrend, then choose your bias.",
        candles: [
            Candle(0, 1.0900, 1.0905, 1.0895, 1.0902),
            Candle(1, 1.0902, 1.0908, 1.0898, 1.0905),
            Candle(2, 1.0905, 1.0910, 1.0900, 1.0907),
            Candle(3, 1.0907, 1.0912, 1.0903, 1.0909),
            Candle(4, 1.0909, 1.0914, 1.0905, 1.0911),
            Candle(5, 1.0911, 1.0918, 1.0908, 1.0916),
            Candle(6, 1.0918, 1.0955, 1.0917, 1.0952),
            Candle(7, 1.0952, 1.0965, 1.0938, 1.0960),
            Candle(8, 1.0960, 1.0968, 1.0955, 1.0958),
            Candle(9, 1.0958, 1.0960, 1.0945, 1.0948),
            Candle(10, 1.0948, 1.0950, 1.0935, 1.0938),
            Candle(11, 1.0938, 1.0955, 1.0936, 1.0952),
            Candle(12, 1.0952, 1.0968, 1.0950, 1.0965),
            Candle(13, 1.0965, 1.0978, 1.0963, 1.0975),
            Candle(14, 1.0975, 1.0988, 1.0973, 1.0985),
            Candle(15, 1.0985, 1.0995, 1.0982, 1.0992),
            Candle(16, 1.0992, 1.1005, 1.0990, 1.1002),
            Candle(17, 1.1002, 1.1012, 1.1000, 1.1009),
            Candle(18, 1.1009, 1.1018, 1.1006, 1.1015),
            Candle(19, 1.1015, 1.1024, 1.1012, 1.1021),
            Candle(20, 1.1021, 1.1030, 1.1018, 1.1027),
            Candle(21, 1.1027, 1.1035, 1.1024, 1.1032),
            Candle(22, 1.1032, 1.1040, 1.1029, 1.1037),
            Candle(23, 1.1037, 1.1045, 1.1034, 1.1042)
        ],
        correctZone: PriceZone(startIndex: 9, endIndex: 11, priceLow: 1.0935, priceHigh: 1.0950),
        correctBias: .long,
        zoneLabel: "pullback zone in the uptrend",
        modelAnswer: """
        A strong momentum push (candle 6) drove price up, then it pulled back into roughly 1.0935–1.0950 (candles 9–11) before resuming higher. That pullback is your entry zone.

        In an uptrend you buy these pullbacks rather than chasing the spike: better price, tighter stop (just below the pullback low), and you're aligned with momentum. Bias: LONG. Ideally you'd wait for a bullish confirmation candle off the zone before entering.
        """
    )

    // MARK: - 7. Trend Change

    static let trendChange = PracticeScenario(
        id: 7,
        title: "Catch the Trend Change",
        concept: "Trend",
        relatedChapter: 3,
        pair: "GBP/USD",
        timeframe: "1H",
        task: "Price was falling, then shifted. Draw a box around the support/demand zone that launched the new uptrend (where price broke above the last lower-high), then choose your bias.",
        candles: [
            Candle(0, 1.2680, 1.2684, 1.2668, 1.2670),
            Candle(1, 1.2670, 1.2673, 1.2656, 1.2658),
            Candle(2, 1.2658, 1.2662, 1.2645, 1.2648),
            Candle(3, 1.2648, 1.2660, 1.2646, 1.2657),
            Candle(4, 1.2657, 1.2664, 1.2653, 1.2655),
            Candle(5, 1.2655, 1.2658, 1.2640, 1.2642),
            Candle(6, 1.2642, 1.2645, 1.2628, 1.2630),
            Candle(7, 1.2630, 1.2648, 1.2629, 1.2645),
            Candle(8, 1.2645, 1.2652, 1.2641, 1.2643),
            Candle(9, 1.2643, 1.2646, 1.2632, 1.2634),
            Candle(10, 1.2634, 1.2638, 1.2630, 1.2636),
            Candle(11, 1.2636, 1.2660, 1.2634, 1.2658),
            Candle(12, 1.2658, 1.2672, 1.2656, 1.2670),
            Candle(13, 1.2670, 1.2680, 1.2666, 1.2672),
            Candle(14, 1.2672, 1.2675, 1.2658, 1.2660),
            Candle(15, 1.2660, 1.2664, 1.2646, 1.2648),
            Candle(16, 1.2648, 1.2652, 1.2636, 1.2650),
            Candle(17, 1.2650, 1.2668, 1.2648, 1.2665),
            Candle(18, 1.2665, 1.2682, 1.2663, 1.2679),
            Candle(19, 1.2679, 1.2692, 1.2677, 1.2689),
            Candle(20, 1.2689, 1.2700, 1.2686, 1.2697),
            Candle(21, 1.2697, 1.2708, 1.2694, 1.2705),
            Candle(22, 1.2705, 1.2715, 1.2702, 1.2712),
            Candle(23, 1.2712, 1.2722, 1.2709, 1.2719)
        ],
        correctZone: PriceZone(startIndex: 9, endIndex: 10, priceLow: 1.2630, priceHigh: 1.2644),
        correctBias: .long,
        zoneLabel: "support that launched the trend change",
        modelAnswer: """
        The downtrend printed lower highs and lower lows; the last lower-high sat near 1.2652 (candle 8). Candles 9–10 built a base around 1.2630–1.2644, then candle 11 rallied and broke ABOVE that lower-high — the first sign the trend had flipped from down to up.

        That base is the support/demand that launched the change. Price pulled back to it (candles 15–16), held, and continued up. Bias: LONG — buy the new uptrend from that zone, stop below 1.2630. Wait for the trend to actually break the prior high before flipping bias.
        """
    )

    // MARK: - 8. Trend Pullback (Short)

    static let trendPullbackShort = PracticeScenario(
        id: 8,
        title: "Trend Pullback — Short",
        concept: "Trend-Following",
        relatedChapter: 4,
        pair: "EUR/USD",
        timeframe: "15M",
        task: "Price is in a downtrend and retraced up before continuing lower. Draw a box around the pullback zone you'd sell from, then choose your bias.",
        candles: [
            Candle(0, 1.0850, 1.0854, 1.0842, 1.0844),
            Candle(1, 1.0844, 1.0847, 1.0835, 1.0838),
            Candle(2, 1.0838, 1.0842, 1.0830, 1.0833),
            Candle(3, 1.0833, 1.0838, 1.0828, 1.0835),
            Candle(4, 1.0835, 1.0840, 1.0830, 1.0832),
            Candle(5, 1.0832, 1.0834, 1.0800, 1.0803),
            Candle(6, 1.0803, 1.0812, 1.0801, 1.0808),
            Candle(7, 1.0808, 1.0810, 1.0795, 1.0798),
            Candle(8, 1.0798, 1.0802, 1.0788, 1.0791),
            Candle(9, 1.0791, 1.0805, 1.0790, 1.0803),
            Candle(10, 1.0803, 1.0815, 1.0801, 1.0812),
            Candle(11, 1.0812, 1.0818, 1.0808, 1.0810),
            Candle(12, 1.0810, 1.0812, 1.0796, 1.0798),
            Candle(13, 1.0798, 1.0800, 1.0784, 1.0787),
            Candle(14, 1.0787, 1.0790, 1.0774, 1.0777),
            Candle(15, 1.0777, 1.0780, 1.0764, 1.0767),
            Candle(16, 1.0767, 1.0770, 1.0754, 1.0757),
            Candle(17, 1.0757, 1.0760, 1.0744, 1.0747),
            Candle(18, 1.0747, 1.0750, 1.0735, 1.0738),
            Candle(19, 1.0738, 1.0741, 1.0726, 1.0729),
            Candle(20, 1.0729, 1.0732, 1.0717, 1.0720),
            Candle(21, 1.0720, 1.0723, 1.0709, 1.0712),
            Candle(22, 1.0712, 1.0715, 1.0701, 1.0704),
            Candle(23, 1.0704, 1.0707, 1.0693, 1.0696)
        ],
        correctZone: PriceZone(startIndex: 9, endIndex: 11, priceLow: 1.0805, priceHigh: 1.0818),
        correctBias: .short,
        zoneLabel: "pullback zone in the downtrend",
        modelAnswer: """
        The market is in a clear downtrend (lower highs and lower lows). After a sharp drop, price retraced UP into roughly 1.0805–1.0818 (candles 9–11), then rejected and continued lower.

        That retracement is your entry zone: in a downtrend you sell the rallies rather than chasing the drop. Bias: SHORT — sell from the pullback zone, stop just above it (~1.0818), and ride the trend down. Ideally wait for a bearish confirmation candle off the zone.
        """
    )

    // MARK: - 9. Trend Continuation

    static let trendContinuation = PracticeScenario(
        id: 9,
        title: "Trade the Continuation",
        concept: "Trend-Following",
        relatedChapter: 4,
        pair: "USD/CAD",
        timeframe: "1H",
        task: "An uptrend made a new high, pulled back, and continued. Draw a box around the support/pullback zone you'd buy the continuation from, then choose your bias.",
        candles: [
            Candle(0, 1.3400, 1.3412, 1.3398, 1.3410),
            Candle(1, 1.3410, 1.3422, 1.3408, 1.3420),
            Candle(2, 1.3420, 1.3432, 1.3418, 1.3428),
            Candle(3, 1.3428, 1.3440, 1.3426, 1.3437),
            Candle(4, 1.3437, 1.3445, 1.3434, 1.3442),
            Candle(5, 1.3442, 1.3446, 1.3432, 1.3434),
            Candle(6, 1.3434, 1.3437, 1.3424, 1.3427),
            Candle(7, 1.3427, 1.3430, 1.3420, 1.3423),
            Candle(8, 1.3423, 1.3450, 1.3422, 1.3447),
            Candle(9, 1.3447, 1.3465, 1.3445, 1.3462),
            Candle(10, 1.3462, 1.3475, 1.3460, 1.3472),
            Candle(11, 1.3472, 1.3478, 1.3466, 1.3468),
            Candle(12, 1.3468, 1.3470, 1.3455, 1.3457),
            Candle(13, 1.3457, 1.3460, 1.3446, 1.3448),
            Candle(14, 1.3448, 1.3451, 1.3435, 1.3438),
            Candle(15, 1.3438, 1.3442, 1.3424, 1.3440),
            Candle(16, 1.3440, 1.3458, 1.3438, 1.3455),
            Candle(17, 1.3455, 1.3472, 1.3453, 1.3469),
            Candle(18, 1.3469, 1.3485, 1.3467, 1.3482),
            Candle(19, 1.3482, 1.3498, 1.3480, 1.3495),
            Candle(20, 1.3495, 1.3510, 1.3493, 1.3507),
            Candle(21, 1.3507, 1.3520, 1.3505, 1.3517),
            Candle(22, 1.3517, 1.3530, 1.3515, 1.3527),
            Candle(23, 1.3527, 1.3540, 1.3525, 1.3537)
        ],
        correctZone: PriceZone(startIndex: 6, endIndex: 7, priceLow: 1.3420, priceHigh: 1.3428),
        correctBias: .long,
        zoneLabel: "continuation support zone",
        modelAnswer: """
        The market was already trending up. The base at 1.3420–1.3428 (candles 6–7) launched an impulsive leg that broke the prior high (~1.3445) — confirming the uptrend continues. That makes it a high-quality support/pullback zone.

        Price pulled back into it (around candle 15), held, and resumed the uptrend. Bias: LONG — this is the bread-and-butter continuation trade: buy the pullback into support in the direction of the trend, stop just below 1.3420, and ride the next leg up.
        """
    )

    // MARK: - 10. No-Trade Discipline Drill

    static let noTradeRange = PracticeScenario(
        id: 10,
        title: "Is There an A+ Setup?",
        concept: "Discipline",
        relatedChapter: 7,
        pair: "EUR/USD",
        timeframe: "1H",
        task: "Read this chart honestly. If there's a clean, high-probability setup, mark it and choose a bias. If there isn't — choose the disciplined option.",
        candles: [
            Candle(0, 1.1000, 1.1008, 1.0994, 1.1003),
            Candle(1, 1.1003, 1.1010, 1.0997, 1.0999),
            Candle(2, 1.0999, 1.1007, 1.0993, 1.1004),
            Candle(3, 1.1004, 1.1011, 1.0998, 1.1000),
            Candle(4, 1.1000, 1.1009, 1.0995, 1.1006),
            Candle(5, 1.1006, 1.1012, 1.0999, 1.1001),
            Candle(6, 1.1001, 1.1010, 1.0996, 1.1005),
            Candle(7, 1.1005, 1.1013, 1.0998, 1.0999),
            Candle(8, 1.0999, 1.1008, 1.0994, 1.1004),
            Candle(9, 1.1004, 1.1011, 1.0997, 1.1000),
            Candle(10, 1.1000, 1.1009, 1.0995, 1.1006),
            Candle(11, 1.1006, 1.1012, 1.0999, 1.1002),
            Candle(12, 1.1002, 1.1010, 1.0996, 1.1005),
            Candle(13, 1.1005, 1.1013, 1.0998, 1.1000),
            Candle(14, 1.1000, 1.1008, 1.0994, 1.1004),
            Candle(15, 1.1004, 1.1011, 1.0997, 1.0999),
            Candle(16, 1.0999, 1.1007, 1.0995, 1.1005),
            Candle(17, 1.1005, 1.1012, 1.0998, 1.1001),
            Candle(18, 1.1001, 1.1009, 1.0996, 1.1004),
            Candle(19, 1.1004, 1.1011, 1.0997, 1.1000),
            Candle(20, 1.1000, 1.1008, 1.0995, 1.1005),
            Candle(21, 1.1005, 1.1012, 1.0998, 1.1002),
            Candle(22, 1.1002, 1.1010, 1.0996, 1.1004),
            Candle(23, 1.1004, 1.1011, 1.0998, 1.1001)
        ],
        correctZone: PriceZone(startIndex: 0, endIndex: 23, priceLow: 1.0993, priceHigh: 1.1013),
        correctBias: .noTrade,
        zoneLabel: "(no clean setup)",
        modelAnswer: """
        This is choppy, sideways price action trapped between ~1.0995 and ~1.1012 — no higher-highs/higher-lows, no clear trend (a 50 EMA here would be flat with price crossing it constantly), and no clean reaction off a level. Price is sitting at equilibrium with no edge in either direction.

        The correct, professional answer is NO TRADE. Forcing a setup in this chop is exactly the over-trading that drains accounts. Patience for A+ setups is part of the strategy — standing aside IS a decision, and often the most profitable one.
        """,
        requiresZone: false
    )

    // MARK: - 11. Resistance Zone

    static let resistanceZone = PracticeScenario(
        id: 11,
        title: "Find the Resistance",
        concept: "Key Levels",
        relatedChapter: 3,
        pair: "GBP/USD",
        timeframe: "1H",
        task: "Price keeps getting rejected from the same area overhead. Draw a box around the resistance ZONE you would look to sell from, then choose your bias.",
        candles: [
            Candle(0, 1.2640, 1.2652, 1.2638, 1.2650),
            Candle(1, 1.2650, 1.2664, 1.2648, 1.2662),
            Candle(2, 1.2662, 1.2676, 1.2660, 1.2674),
            Candle(3, 1.2674, 1.2702, 1.2672, 1.2698),
            Candle(4, 1.2698, 1.2700, 1.2684, 1.2686),
            Candle(5, 1.2686, 1.2690, 1.2672, 1.2675),
            Candle(6, 1.2675, 1.2678, 1.2662, 1.2665),
            Candle(7, 1.2665, 1.2680, 1.2663, 1.2678),
            Candle(8, 1.2678, 1.2692, 1.2676, 1.2690),
            Candle(9, 1.2690, 1.2704, 1.2688, 1.2700),
            Candle(10, 1.2700, 1.2703, 1.2686, 1.2688),
            Candle(11, 1.2688, 1.2691, 1.2674, 1.2677),
            Candle(12, 1.2677, 1.2680, 1.2666, 1.2669),
            Candle(13, 1.2669, 1.2684, 1.2667, 1.2682),
            Candle(14, 1.2682, 1.2696, 1.2680, 1.2694),
            Candle(15, 1.2694, 1.2706, 1.2692, 1.2701),
            Candle(16, 1.2701, 1.2704, 1.2686, 1.2688),
            Candle(17, 1.2688, 1.2691, 1.2672, 1.2675),
            Candle(18, 1.2675, 1.2678, 1.2660, 1.2663),
            Candle(19, 1.2663, 1.2666, 1.2648, 1.2651),
            Candle(20, 1.2651, 1.2654, 1.2636, 1.2639),
            Candle(21, 1.2639, 1.2642, 1.2624, 1.2627),
            Candle(22, 1.2627, 1.2630, 1.2612, 1.2615),
            Candle(23, 1.2615, 1.2618, 1.2600, 1.2603)
        ],
        correctZone: PriceZone(startIndex: 3, endIndex: 16, priceLow: 1.2698, priceHigh: 1.2708),
        correctBias: .short,
        zoneLabel: "resistance zone",
        modelAnswer: """
        Price tagged ~1.2698–1.2708 three times (candles 3, 9 and 15) and was rejected each time. That repeated rejection defines a RESISTANCE ZONE — sellers keep defending it.

        Bias: SHORT. You wait for price to rally back into the box and look for a bearish reaction before entering, with a stop just above the zone. As always, treat it as a zone, not an exact line, and favour levels tested several times.
        """
    )

    // MARK: - 12. False Breakout

    static let falseBreakout = PracticeScenario(
        id: 12,
        title: "Spot the False Breakout",
        concept: "Key Levels",
        relatedChapter: 3,
        pair: "EUR/USD",
        timeframe: "15M",
        task: "Price spiked above a ceiling to trap breakout buyers, then reversed hard. Draw a box around the resistance zone where it reversed, then choose your bias.",
        candles: [
            Candle(0, 1.1000, 1.1014, 1.0998, 1.1012),
            Candle(1, 1.1012, 1.1028, 1.1010, 1.1025),
            Candle(2, 1.1025, 1.1042, 1.1023, 1.1040),
            Candle(3, 1.1040, 1.1050, 1.1038, 1.1047),
            Candle(4, 1.1047, 1.1049, 1.1032, 1.1035),
            Candle(5, 1.1035, 1.1038, 1.1022, 1.1025),
            Candle(6, 1.1025, 1.1040, 1.1023, 1.1038),
            Candle(7, 1.1038, 1.1051, 1.1036, 1.1045),
            Candle(8, 1.1045, 1.1048, 1.1033, 1.1036),
            Candle(9, 1.1036, 1.1039, 1.1028, 1.1031),
            Candle(10, 1.1031, 1.1045, 1.1029, 1.1043),
            Candle(11, 1.1043, 1.1048, 1.1040, 1.1042),
            Candle(12, 1.1042, 1.1062, 1.1041, 1.1044),
            Candle(13, 1.1044, 1.1046, 1.1028, 1.1030),
            Candle(14, 1.1030, 1.1033, 1.1016, 1.1019),
            Candle(15, 1.1019, 1.1022, 1.1006, 1.1009),
            Candle(16, 1.1009, 1.1024, 1.1007, 1.1021),
            Candle(17, 1.1021, 1.1026, 1.1012, 1.1014),
            Candle(18, 1.1014, 1.1017, 1.1000, 1.1003),
            Candle(19, 1.1003, 1.1006, 1.0990, 1.0993),
            Candle(20, 1.0993, 1.0996, 1.0980, 1.0983),
            Candle(21, 1.0983, 1.0986, 1.0970, 1.0973),
            Candle(22, 1.0973, 1.0976, 1.0960, 1.0963),
            Candle(23, 1.0963, 1.0966, 1.0950, 1.0953)
        ],
        correctZone: PriceZone(startIndex: 11, endIndex: 13, priceLow: 1.1050, priceHigh: 1.1062),
        correctBias: .short,
        zoneLabel: "resistance zone of the false breakout",
        modelAnswer: """
        Price built a ceiling near 1.1050 (candles 3 and 7). Candle 12 spiked ABOVE it to 1.1062 — a false breakout that trapped buyers chasing the "break" — and closed back down with a long upper wick. Candle 13 then dropped hard and a downtrend followed.

        The reversal zone is ~1.1050–1.1062 (candles 11–13). Bias: SHORT — you don't buy the breakout the crowd chased; you sell the failure once price rejects back below the ceiling, stop just above 1.1062, targeting the lows below.
        """
    )
}
