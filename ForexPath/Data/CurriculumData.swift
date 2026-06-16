import Foundation

/// The complete, intentionally-focused curriculum.
///
/// Philosophy: teach what actually decides whether a retail trader survives in the
/// REAL market — in real depth, with concrete numbers and worked examples, not
/// jargon or one-line blurbs. The honest base rate is that most retail traders lose,
/// so this path is built around the things with genuine, defensible value:
/// understanding costs, what truly moves currencies (fundamentals), ONE robust and
/// evidence-supported strategy (trend-following), expectancy, strict risk control,
/// proving an edge with data (back/forward-testing), and the psychology to execute.
/// No guarantees — but this is a realistic, complete-enough foundation to start
/// trading with real understanding and to protect your capital while you learn.
enum CurriculumData {

    static let chapters: [Chapter] = [
        chapter1, chapter2, chapter3, chapter4, chapter5, chapter6, chapter7, chapter8
    ]

    static func chapter(withID id: Int) -> Chapter? {
        chapters.first { $0.id == id }
    }

    // MARK: - Chapter 1

    static let chapter1 = Chapter(
        id: 1,
        title: "The Game entry",
        subtitle: "How forex actually works, the honest odds, costs, leverage, and brokers.",
        icon: "globe",
        lessons: [
            Lesson(
                id: 0,
                title: "What you're really doing and the odds",
                body: """
                Forex trading is exchanging one currency for another to profit from a change in their relative value. You always trade a PAIR, written BASE/QUOTE — e.g. EUR/USD. The price (say 1.0850) means 1 Euro costs 1.0850 US Dollars. The base is EUR, the quote is USD.

                You see two prices: the BID (what you can sell at) and the ASK (what you can buy at). If you think the Euro will rise against the Dollar you BUY EUR/USD ("go long"); if you think it will fall you SELL ("go short"). You profit if price moves your way and lose if it moves against — and you can profit in both directions, which is part of forex's appeal.

                Now the truth most courses bury: the MAJORITY OF RETAIL TRADERS LOSE MONEY. Brokers in regulated regions are legally required to publish this, and the figure is consistently 70–80% of accounts losing. Read that again. This is a skill with a negative starting base rate, like trying to beat a casino. Most people lose for a handful of repeatable reasons: trading costs eat them, leverage blows them up, they have no real edge, and emotion makes them break their own rules.

                So what does winning actually require? Two things, and only two: (1) a small, repeatable EDGE — a method that, over many trades, makes more than it loses (positive "expectancy", which we'll quantify in Chapter 5); and (2) SURVIVAL — managing risk so a losing streak can't wipe you out before your edge has time to work.

                Reframe your goal. You are not here "to be right" or to predict the next candle. A single trade is almost random — it can lose even when you did everything correctly. You are here to run a positive-expectancy process over hundreds of trades while protecting your capital. That mental shift — from gambler to business operator — is the first real step, and most people never make it.
                """,
                keyPoints: [
                    "A pair is BASE/QUOTE; buy if base will rise, sell if it will fall.",
                    "Bid = sell price, Ask = buy price.",
                    "Most retail traders lose (70–80%) — treat that as your starting reality.",
                    "Winning = a small repeatable EDGE + SURVIVING long enough to use it.",
                    "Any single trade is near-random; the long run is everything."
                ]
            ),
            Lesson(
                id: 1,
                title: "Costs: your first and constant opponent",
                body: """
                Before the market moves a single pip, you are already losing — because trading costs money on every position. Master this or it quietly bleeds you dry.

                THE SPREAD. The gap between bid and ask. If EUR/USD shows 1.08500 / 1.08512, the spread is 1.2 pips. You buy at the ask and can only sell at the (lower) bid, so you start every trade slightly underwater. On a 0.10 lot (a "mini" lot, where 1 pip ≈ $1), a 1.2-pip spread costs you about $1.20 to open the trade. Trivial once — but take 100 trades and that's ~$120 gone purely in spread, before any wins or losses. This is exactly why over-trading is lethal.

                COMMISSION. Some account types charge a raw (near-zero) spread plus a fixed commission, e.g. $3.50 per side per standard lot. Whether spread-only or spread+commission is cheaper depends on the pair and your size — compare the all-in cost, not the headline spread.

                SWAP (overnight financing). Hold a position past the daily rollover and you pay or receive interest based on the rate difference between the two currencies. Hold the higher-yielding currency and you may earn a small swap; hold the lower-yielder and you pay. On Wednesdays it's often charged triple (to cover the weekend). For multi-day trend trades, check the swap — it can add up.

                SLIPPAGE. In fast or thin markets (news, market open/close) your order fills at a worse price than you clicked. Your "20-pip stop" might execute at 24 pips. Slippage is worst around high-impact news — another reason to avoid trading it.

                The practical takeaways are concrete: trade the most LIQUID majors (EUR/USD, USD/JPY, GBP/USD) where spreads are tightest; take FEWER, higher-quality trades; avoid exotic pairs (e.g. USD/TRY) with huge spreads; and stay out around major news when spreads balloon. Costs are the one opponent you face on literally every trade — minimise them by design.
                """,
                keyPoints: [
                    "Spread = bid/ask gap; you start every trade slightly down.",
                    "On a 0.1 lot, ~1 pip ≈ $1 — 100 trades of spread is real money.",
                    "Compare all-in cost: spread-only vs spread+commission.",
                    "Swap = overnight interest, debited or credited (triple on Wednesdays).",
                    "Slippage worsens in fast/news markets — fills come worse than clicked.",
                    "Trade liquid majors, fewer trades, avoid exotics and news."
                ]
            ),
            Lesson(
                id: 2,
                title: "Leverage & margin — respect the chainsaw",
                body: """
                Leverage lets you control a large position with a small deposit. At 1:100 leverage, $1,000 of your money (the MARGIN) can control a $100,000 position (one standard lot). It magnifies BOTH profit and loss in exact proportion — it is a risk multiplier, not free money.

                Here's the math that kills accounts. One standard lot of EUR/USD is worth about $10 per pip. If you open a full standard lot on a $1,000 account (using 1:100 leverage to the hilt), then a move of just 100 pips against you = $1,000 = your entire account. EUR/USD can move 100 pips in a single ordinary day. So maximum leverage turns a normal daily wiggle into a blown account.

                MARGIN terms you'll see: "used margin" (locked to hold your trades), "free margin" (what's left), and "margin level" (equity ÷ used margin). If price moves against you and your margin level falls too far, the broker issues a MARGIN CALL and then a STOP-OUT — it automatically closes your positions to stop your balance going negative. Being stopped out by the broker is the worst way to exit: you had no say.

                The professional approach flips the logic entirely: you NEVER ask "how big a position does my leverage allow?" You ask "what position size keeps my risk at 1% if my stop is hit?" (Chapter 5). Used that way, leverage is simply a convenience that lets you hold a correctly-sized position without tying up all your cash — not a reason to bet bigger.

                Note: many regulators (Europe, UK, Australia) cap retail leverage at around 1:30 precisely because high leverage destroys retail accounts. Offshore brokers offering 1:500 or 1:1000 are dangling rope to hang yourself with. More leverage available is not a feature — it's a temptation to size recklessly.
                """,
                keyPoints: [
                    "Leverage magnifies losses exactly as much as gains.",
                    "1 standard lot EUR/USD ≈ $10/pip — full size on a small account = ruin from a normal daily move.",
                    "Margin call / stop-out = the broker force-closes you; avoid ever getting there.",
                    "Size by RISK (1% rule), never by what margin allows.",
                    "Sky-high offshore leverage is a temptation, not an advantage."
                ]
            ),
            Lesson(
                id: 3,
                title: "Choosing a broker & account (and avoiding scams)",
                body: """
                Your broker holds your money and fills your trades, so this choice is not a detail. Three things matter most.

                REGULATION first. Use a broker regulated by a serious authority — FCA (UK), ASIC (Australia), CySEC (EU), CFTC/NFA (US), FSCA (South Africa), etc. Regulation means segregated client funds, dispute resolution, and rules against the worst behaviour. An unregulated offshore broker can widen spreads against you, refuse withdrawals, or simply vanish. No spread saving is worth an unregulated broker.

                COSTS & EXECUTION next. Compare the all-in cost on the pairs you'll trade (spread + commission). Prefer brokers with fast, reliable execution and minimal "requotes". A standard spread account is fine to start; raw-spread + commission accounts can be cheaper at size.

                ACCOUNT SIZE & TYPE. Start on a DEMO account (free, real-time prices, fake money) until you're consistent. When you go live, use a MICRO or CENT account and the smallest size possible — many brokers let you trade 0.01 lots (1 cent/pip). The goal early on is cheap experience, not income.

                RED FLAGS that scream "walk away": promises of guaranteed returns; "account managers" who'll trade for you; pressure to deposit more; deposit "bonuses" with strings that lock your funds; signal-sellers and "gurus" guaranteeing profits; and anyone on social media flashing rented lifestyles to sell you a course or a copy-trade. The forex space is full of predators selling to beginners. The only person who should control your trades is you, and the only edge worth having is one you've tested yourself (Chapter 6).
                """,
                keyPoints: [
                    "Only use a broker regulated by a serious authority (FCA/ASIC/CySEC/CFTC...).",
                    "Compare all-in cost and execution quality on YOUR pairs.",
                    "Start on demo; first live account = micro/cent, smallest size.",
                    "Red flags: guaranteed returns, 'account managers', bonuses, signal-sellers, gurus.",
                    "Control your own trades; trust only an edge you've tested."
                ]
            ),
            Lesson(
                id: 4,
                title: "Order types & placing a trade",
                body: """
                Knowing the strategy is useless if you can't place the trade correctly. There are three core order types, and you'll use all of them.

                • MARKET order — buy or sell immediately at the current price. Simple, but in fast markets you may get slippage (a slightly worse fill). Use it when you want in or out NOW.
                • LIMIT order — an order to buy BELOW the current price, or sell ABOVE it — i.e. at a BETTER price, executed only if price reaches it. This is how you pre-set a pullback entry: in an uptrend you place a BUY LIMIT at your support/EMA zone and the broker fills you automatically if price pulls back — no screen-watching needed.
                • STOP order — an order to buy ABOVE the current price, or sell BELOW it. It triggers on momentum, so it's used for breakout entries — and crucially, your STOP-LOSS is itself a stop order (a sell-stop below a long that closes you out if price falls there).

                Placing a trade is then a checklist: pick the pair and direction; set the lot size from the Risk Calculator (never by feel); set the STOP-LOSS price (where your idea is wrong) and the TAKE-PROFIT price (your target) so both are attached to the position from the very start; confirm the dollar risk is ~1%; then submit. Attaching SL and TP at entry is non-negotiable — it removes in-trade emotion and makes it impossible to "forget" your stop.

                Pending limit/stop orders are a beginner's best friend: they let you PLAN the trade while you're calm and let the platform execute it, so you're never glued to the chart or tempted to chase. Set it and walk away.
                """,
                keyPoints: [
                    "Market order = fill now (risk of slippage); use when you want in/out immediately.",
                    "Limit order = better price; a BUY LIMIT pre-sets a pullback entry automatically.",
                    "Stop order = triggers on momentum; your stop-loss is itself a stop order.",
                    "Always attach STOP-LOSS and TAKE-PROFIT at entry — never trade without them.",
                    "Pending orders let you plan calmly and let the platform execute — no chasing."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "In EUR/USD at 1.0850, what does the price mean?",
                options: ["1 USD costs 1.0850 EUR", "1 EUR costs 1.0850 USD", "The spread is 1.0850", "Leverage is 1.0850"],
                correctIndex: 1, explanation: "Price is quote-per-base: 1 EUR (base) costs 1.0850 USD (quote)."),
            QuizQuestion(id: 1, prompt: "What is the honest base rate for retail forex traders?",
                options: ["Most are profitable", "Most lose money (70–80%)", "Everyone breaks even", "Results are purely random"],
                correctIndex: 1, explanation: "Regulated brokers must disclose it — consistently 70–80% of retail accounts lose."),
            QuizQuestion(id: 2, prompt: "Why is over-trading so damaging?",
                options: ["It looks unprofessional", "You pay spread/commission on every extra trade", "Brokers ban it", "It has no real effect"],
                correctIndex: 1, explanation: "Each trade pays costs again, so churning bleeds the account before you're even right or wrong."),
            QuizQuestion(id: 3, prompt: "A full standard lot of EUR/USD on a $1,000 account is wiped by roughly how big a move?",
                options: ["1,000 pips", "100 pips (a normal day)", "10,000 pips", "It can't be wiped"],
                correctIndex: 1, explanation: "~$10/pip × 100 pips = $1,000. Max leverage turns a normal daily move into ruin."),
            QuizQuestion(id: 4, prompt: "Which is a major red flag when choosing a broker/service?",
                options: ["Regulation by the FCA", "A free demo account", "Guaranteed returns and 'account managers'", "Offering micro lots"],
                correctIndex: 2, explanation: "Guaranteed returns and people offering to trade your money are classic scams. Stay regulated and self-directed.")
        ]
    )

    // MARK: - Chapter 2

    static let chapter2 = Chapter(
        id: 2,
        title: "What Moves Currencies",
        subtitle: "The fundamentals that actually drive price — rates, data, sentiment, news.",
        icon: "building.columns",
        lessons: [
            Lesson(
                id: 0,
                title: "Interest rates & central banks (the #1 driver)",
                body: """
                If you understand one fundamental force, make it this: INTEREST RATES set by central banks are the single biggest long-term driver of currency value. The Federal Reserve sets USD rates, the ECB sets EUR, the Bank of England GBP, the Bank of Japan JPY, and so on.

                Capital chases yield. When a country's interest rate is higher (or rising), holding its currency pays more, so global money flows in and the currency tends to STRENGTHEN. When rates are low or being cut, money leaves and it tends to WEAKEN. What moves price is less the current rate and more the EXPECTED CHANGE and the DIFFERENCE between two countries' rates (the "rate differential").

                Vocabulary you'll hear constantly: a central bank is HAWKISH when it's raising rates or signalling it will (generally currency-positive), and DOVISH when cutting or signalling cuts (currency-negative). Markets price in expectations ahead of time, so a currency can rally for weeks simply because traders expect hikes — and then fall on the actual hike if the bank sounds less hawkish than hoped ("buy the rumour, sell the fact").

                Concrete example of why this matters to you: in 2022 the Fed hiked aggressively while the Bank of Japan held rates near zero. That widening USD–JPY rate differential drove a massive, months-long uptrend in USD/JPY (from ~115 to ~150). A trend-follower (Chapter 4) who simply traded with that trend had the fundamental wind at their back the whole time. You don't need to forecast central banks — you need to know which way the rate story leans for your pair, because it tells you which direction has the odds for weeks or months.
                """,
                keyPoints: [
                    "Interest rates (and rate expectations) are the dominant FX driver.",
                    "Higher/rising rates attract capital → currency tends to strengthen.",
                    "What moves price = the EXPECTED change and the rate DIFFERENTIAL.",
                    "Hawkish = tightening (bullish); dovish = easing (bearish).",
                    "Rate differentials drive the big, multi-month trends you want to ride."
                ]
            ),
            Lesson(
                id: 1,
                title: "Economic data & risk sentiment",
                body: """
                Between rate decisions, the market hunts for clues about where rates go next, and that's what economic DATA provides. The releases that move FX most:

                • INFLATION (CPI) — the big one right now. Hotter-than-expected inflation pressures a central bank to hike, which is usually bullish for that currency.
                • EMPLOYMENT — especially US Non-Farm Payrolls (NFP), released the first Friday of each month. Strong jobs support tighter policy.
                • GROWTH & activity — GDP, retail sales, PMI surveys. They paint the overall health that shapes policy.

                The key insight: data matters because of how it changes RATE EXPECTATIONS, and because of how it lands versus the FORECAST. A "good" number that's still below what analysts expected can sink a currency, and vice-versa. The market trades the surprise, not the absolute value.

                There's a second force: RISK SENTIMENT (the market's mood). In "RISK-ON" periods (optimism), money flows to higher-yielding and commodity currencies (AUD, NZD) and out of safe havens. In "RISK-OFF" periods (fear — wars, crises, crashes), money stampedes into SAFE HAVENS: primarily the US Dollar, plus the Japanese Yen and Swiss Franc. The Dollar is the world's reserve currency, so it often rises in a global panic even when the crisis started in the US. As a beginner you don't trade these releases — you USE them as context: is the broad backdrop supporting strength or weakness in the currencies I'm trading? When your technical trend and the fundamental lean agree, that's your highest-confidence setup.
                """,
                keyPoints: [
                    "CPI, jobs (NFP) and GDP move price by shifting rate expectations.",
                    "Markets trade the SURPRISE vs forecast, not the raw number.",
                    "Risk-on → higher-yield/commodity currencies; risk-off → USD/JPY/CHF.",
                    "USD is the world's safe haven — often rises in any global panic.",
                    "Best setups: technical trend AND fundamental lean point the same way."
                ]
            ),
            Lesson(
                id: 2,
                title: "News events: why beginners shouldn't trade them",
                body: """
                High-impact events — central-bank rate decisions and press conferences, CPI, NFP — cause violent, fast moves. Beginners see those big candles and think "easy money". It is the opposite, and here's specifically why.

                In the seconds around a release: spreads widen dramatically (your 1-pip EUR/USD spread can jump to 10+ pips), price whipsaws hard in BOTH directions before settling, orders fill with heavy slippage, and stops get jumped (price gaps straight through your stop to a worse price). You can be "right" on the direction and still lose, because the initial spike runs the other way first and stops you out. The move is also often priced in already, so the reaction is unpredictable.

                The professional habit is the reverse of gambling on news: keep an ECONOMIC CALENDAR open (free at ForexFactory or Investing.com — filter for high-impact "red" events on your pairs and their times in your timezone). Then either be FLAT (no position) going into a major release, or make sure your stops are already set and your risk is small. You are protecting yourself from being blindsided, not trying to profit from chaos.

                Your money is made in the clean, orderly TRENDS between the events — not in the two-minute storm around them. There will be thousands of calm setups over your career; you never need to trade a single news spike. Discipline here alone saves many beginners from blowing up.
                """,
                keyPoints: [
                    "Around news: spreads blow out, price whipsaws, stops get slipped/jumped.",
                    "You can be right on direction and still get stopped by the initial spike.",
                    "Keep an economic calendar; know high-impact event times for your pairs.",
                    "Be flat or already-protected into major releases.",
                    "Trade the calm trends between events — never the spike itself."
                ]
            ),
            Lesson(
                id: 3,
                title: "Sessions, timing & liquidity",
                body: """
                Forex trades 24 hours a day, 5 days a week — but not all hours are equal, and trading the wrong ones quietly costs you.

                There are three main sessions: ASIAN (Tokyo/Sydney), LONDON, and NEW YORK. Liquidity and volatility are highest during the LONDON session and especially the LONDON–NEW YORK OVERLAP (roughly 13:00–16:00 GMT). That overlap is when the most volume trades: spreads are tightest, moves are cleanest, and trends are most likely to actually go somewhere. It's prime time for most strategies.

                The ASIAN session is usually quieter and more range-bound — fine if you trade ranges, but a common trap if you're trend-trading, because "breakouts" in thin Asian liquidity often fail. And the dead hours around the daily rollover (late New York) have the widest spreads and thinnest liquidity — avoid them.

                The practical rule: pick the SESSION that fits your strategy and your timezone, and trade it consistently. You do NOT need to be at the screen all day — trading every hour just multiplies costs and bad decisions. A trend-follower on the H4/Daily might check the chart only a couple of times a day, at session opens. Decide your trading hours, write them into your plan (Chapter 8), and ignore the rest of the clock. Discipline about WHEN you trade is as real an edge as WHAT you trade.
                """,
                keyPoints: [
                    "Forex is 24/5, but hours differ hugely in liquidity and quality.",
                    "London and the London–NY overlap (≈13:00–16:00 GMT) = tightest spreads, cleanest moves.",
                    "Asian session is quieter/range-bound; rollover hours have the widest spreads — avoid.",
                    "Pick session(s) that fit your strategy and timezone; trade them consistently.",
                    "You don't need to watch all day — write your hours into your plan."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "What is the dominant long-term driver of a currency's value?",
                options: ["Chart patterns", "Interest rates and rate expectations", "Social media hype", "The day of the week"],
                correctIndex: 1, explanation: "Central-bank interest rates and expectations of them are the primary fundamental driver."),
            QuizQuestion(id: 1, prompt: "A central bank turning 'hawkish' tends to make its currency:",
                options: ["Weaken", "Strengthen", "Vanish", "Stay flat forever"],
                correctIndex: 1, explanation: "Hawkish = raising/likely to raise rates; higher yield attracts capital and tends to strengthen the currency."),
            QuizQuestion(id: 2, prompt: "Economic data primarily moves price because of:",
                options: ["The exact number alone", "How it changes rate expectations and how it lands vs forecast", "The colour of the chart", "Trading volume only"],
                correctIndex: 1, explanation: "Markets trade the surprise versus expectations and what it implies for future rates."),
            QuizQuestion(id: 3, prompt: "In a 'risk-off' (fear) environment, money flows to:",
                options: ["Exotic and commodity currencies", "Safe havens like USD, JPY, CHF", "Whatever dropped most", "Nothing"],
                correctIndex: 1, explanation: "Risk-off favours safe havens — primarily the US Dollar, plus the Yen and Swiss Franc."),
            QuizQuestion(id: 4, prompt: "What's the smart way to handle high-impact news as a beginner?",
                options: ["Trade every release for the big moves", "Use a calendar to stay flat/protected and trade the calm between", "Remove your stops", "Only trade during news"],
                correctIndex: 1, explanation: "Avoid the chaos: know when events hit, stay protected, and trade the orderly trends between them.")
        ]
    )

    // MARK: - Chapter 3

    static let chapter3 = Chapter(
        id: 3,
        title: "Reading the Chart",
        subtitle: "Trend, timeframes, and key levels — the only chart-reading you need.",
        icon: "chart.xyaxis.line",
        lessons: [
            Lesson(
                id: 0,
                title: "Candlesticks & timeframes (the basics, done right)",
                body: """
                A CANDLESTICK summarises price for one period. Each candle has four numbers — Open, High, Low, Close (OHLC). The thick "body" spans open-to-close; the thin "wicks" reach to the high and low. A bullish candle (close above open) is usually green/hollow; a bearish one (close below open) red/filled. A long wick shows price was rejected from that extreme — buyers or sellers pushed it back.

                You do NOT need to memorise 50 candlestick patterns (doji, harami, three-soldiers, etc.). Beginners drown in them and most have no proven edge in isolation. What matters is reading the BIGGER picture the candles draw: is price trending in orderly steps, or chopping sideways?

                TIMEFRAME is the period each candle covers. On a 1-hour (H1) chart each candle = 1 hour; on a Daily (D1) chart each = 1 day. The same market looks calm on the Daily and frantic on the 1-minute. Lower timeframes have far more NOISE — random wiggles that look like signals but aren't. This is why beginners who live on the 1- or 5-minute chart get chopped to pieces.

                Use a TOP-DOWN routine: read the big trend on a higher timeframe (Daily or H4), then drop to a lower one (H1 or M15) only to time your entry in that same direction. We'll trade primarily off H4/Daily in this app's strategy — slower, cleaner, less noise, and it respects that you're not staring at screens all day.
                """,
                keyPoints: [
                    "A candle shows Open/High/Low/Close; body = open→close, wicks = extremes.",
                    "Long wick = rejection of that price.",
                    "Don't memorise dozens of patterns — read the bigger picture.",
                    "Lower timeframes = more noise; higher = cleaner signal.",
                    "Top-down: big trend on Daily/H4, time entries on H1/M15."
                ]
            ),
            Lesson(
                id: 1,
                title: "The trend, and why it's your friend",
                body: """
                Price does one of two things: TRENDS or RANGES. An UPTREND prints higher highs and higher lows (each rally exceeds the last, each dip stays above the last). A DOWNTREND prints lower highs and lower lows. A RANGE drifts sideways between a roughly flat ceiling and floor with no progress.

                "The trend is your friend" survives as a cliché because it's genuinely true — and Chapter 4 shows the hard evidence. Trading WITH the dominant trend means you're aligned with the direction that has momentum and, often, the fundamental rate-story behind it (Chapter 2).

                You need an OBJECTIVE way to define trend so you're not guessing. Two simple methods, pick one:
                • Structure: just read the highs and lows. Higher highs + higher lows = uptrend.
                • Moving average: plot a 50-period EMA (exponential moving average). Price above a RISING 50 EMA = uptrend (trade longs only). Price below a FALLING 50 EMA = downtrend (shorts only). When the EMA is flat and price keeps crossing it, the market is ranging — stand aside.

                A moving average is just the average price over the last N candles, redrawn each candle — it smooths the noise so the underlying direction is visible. The exact number (50) isn't sacred; consistency is. The point is to have a rule that tells you, objectively, "longs only / shorts only / no trade" before you ever look for an entry.
                """,
                keyPoints: [
                    "Uptrend = higher highs & higher lows; downtrend = the reverse; range = sideways.",
                    "Trading with the trend aligns you with momentum (and often the rate-story).",
                    "Define trend objectively: structure (highs/lows) or a 50 EMA.",
                    "Above rising 50 EMA = longs only; below falling 50 EMA = shorts only.",
                    "Flat EMA / price crossing it repeatedly = range = stand aside."
                ]
            ),
            Lesson(
                id: 2,
                title: "Support, resistance & ranges",
                body: """
                SUPPORT is a price area where buyers have repeatedly stepped in and stopped price falling; RESISTANCE is where sellers have repeatedly stopped it rising. Draw them as ZONES — small boxes a few pips tall — not exact lines, because orders cluster across an area, not at one perfect price.

                Why do levels work at all? Memory and orders. Traders remember where price reversed and place orders there; institutions leave resting orders at obvious levels; and once enough people watch a level, their collective action makes it self-fulfilling. The strongest levels are the ones the HIGHER timeframe has respected MULTIPLE times — a level touched once is a maybe; touched three times is significant.

                Levels behave in two ways. They HOLD (price reaches the zone and reverses), or they BREAK (price pushes through). A powerful pattern is the FLIP: when broken support is revisited from above it often becomes resistance, and broken resistance becomes support. Those flipped levels are high-quality places to act.

                Here's how levels combine with trend — this is the core of your edge. In an UPTREND, you don't buy randomly; you wait for a pullback DOWN to support (or the rising EMA) and buy there — joining the trend at a good price with a tight stop just below. In a DOWNTREND, you wait for a rally UP into resistance and sell. The trend tells you WHICH WAY to trade; the level tells you WHERE to do it. Keep the chart clean: a handful of meaningful zones beats a screen full of lines. If everything is a level, nothing is.
                """,
                keyPoints: [
                    "Support/resistance are ZONES, not exact lines.",
                    "Strongest levels: higher-timeframe, respected multiple times.",
                    "Levels HOLD or BREAK; broken support often FLIPS to resistance (and vice-versa).",
                    "Uptrend → buy pullbacks to support; downtrend → sell rallies to resistance.",
                    "Trend = which direction; level = where to act. Keep the chart clean."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "What do the wicks of a candlestick show?",
                options: ["The open and close", "The high and low extremes reached", "The spread", "The volume"],
                correctIndex: 1, explanation: "The body is open→close; the wicks reach to the high and low. A long wick shows rejection."),
            QuizQuestion(id: 1, prompt: "Why do beginners often get 'chopped up' on the 1- and 5-minute charts?",
                options: ["Those charts are broken", "Lower timeframes have far more random noise", "Spreads are zero there", "They trend more"],
                correctIndex: 1, explanation: "Lower timeframes are dominated by noise that looks like signal but isn't."),
            QuizQuestion(id: 2, prompt: "Using a 50 EMA, when do you look ONLY for longs?",
                options: ["Price below a falling EMA", "Price above a rising EMA", "EMA flat", "Always"],
                correctIndex: 1, explanation: "Price above a rising 50 EMA defines an uptrend → longs only."),
            QuizQuestion(id: 3, prompt: "Support and resistance are best drawn as:",
                options: ["Exact single-pip lines", "Zones / small boxes", "Random", "Only round numbers"],
                correctIndex: 1, explanation: "Orders cluster across an area — draw zones, and favour higher-timeframe levels tested multiple times."),
            QuizQuestion(id: 4, prompt: "How do trend and levels combine into an entry?",
                options: ["Trend says which direction; the level says where to act", "Ignore the trend, trade every level", "Levels decide direction", "They're unrelated"],
                correctIndex: 0, explanation: "In an uptrend you buy pullbacks to support; the trend picks direction, the level picks location.")
        ]
    )

    // MARK: - Chapter 4

    static let chapter4 = Chapter(
        id: 4,
        title: "A Robust Strategy: Trend-Following",
        subtitle: "One simple, evidence-backed approach — with a full worked trade.",
        icon: "arrow.up.forward",
        lessons: [
            Lesson(
                id: 0,
                title: "Why trend-following (the actual evidence)",
                body: """
                Of all the approaches sold to retail traders, TREND-FOLLOWING (also called momentum) has by far the strongest real evidence behind it. This isn't an opinion or a guru's claim — it's one of the most studied effects in all of finance.

                Researchers have documented "momentum" across DECADES and dozens of markets — currencies, commodities, stock indices, bonds. The landmark paper "Time Series Momentum" (Moskowitz, Ooi & Pedersen, 2012) showed that assets which have risen over the past several months tend to keep rising, and those that fell tend to keep falling, consistently enough to trade. It's the documented core of the managed-futures / CTA industry that has run real money this way for decades.

                WHY does it persist when most "edges" don't? Two durable reasons. First, fundamentals move slowly: a central bank's hiking cycle (Chapter 2) plays out over months, pushing a currency the same direction for a long time. Second, human behaviour: people react to news gradually and pile into a move late, and they hold losers / sell winners too early — both of which extend trends. These causes aren't going away, which is why the edge has survived being widely known.

                Now the part beginners get wrong: trend-following has a LOW win rate, often UNDER 50%. That feels bad, and it's why most people abandon it. But the edge isn't being right often — it's ASYMMETRY: you take many small losses and a few LARGE winners. One big trend pays for a string of small losers and then some. The entire method is built on one principle: cut losers quickly, let winners run. If you can stomach being wrong more than half the time while staying profitable, this is the most defensible path you can take.

                One honest caveat, so you trust this for the right reason: the EVIDENCE is for trend-following as a CATEGORY — measured on diversified baskets across many markets, holding for weeks to months. The specific ruleset in this app (a 50-EMA pullback on one pair) is a reasonable, defensible TEMPLATE within that family — but it is NOT itself a proven money-maker until YOU validate it (Chapter 6). Use the category's strong evidence as your reason to START here; use your own backtest as your reason to TRUST it. Never confuse "the family has an edge" with "my exact rules have an edge".
                """,
                keyPoints: [
                    "Trend-following/momentum is the most empirically supported retail edge.",
                    "Documented across decades and many markets (e.g. Time-Series Momentum, 2012).",
                    "It persists because fundamentals move slowly and humans react gradually.",
                    "Win rate is often UNDER 50% — that's normal and fine.",
                    "The edge is asymmetry: many small losses, a few big winners.",
                    "Evidence is for the CATEGORY; your exact rules are a template to validate (Ch 6)."
                ]
            ),
            Lesson(
                id: 1,
                title: "The rules — a concrete, mechanical setup",
                body: """
                Here is a complete beginner-friendly plan you can follow mechanically. The exact parameters matter less than applying the SAME rules every time so results are measurable.

                MARKET & TIMEFRAME: EUR/USD (tight spread, clean trends), analysed on the H4 or Daily chart. Slower timeframes = less noise and no need to watch screens all day.

                1) TREND FILTER (direction). Plot the 50 EMA. If price is above a rising 50 EMA → you may only look for LONGS. Below a falling 50 EMA → only SHORTS. If the EMA is flat and price keeps crossing it → NO TRADE, it's a range.

                2) LOCATION (where). In an uptrend, wait for a PULLBACK — price dipping back toward the rising 50 EMA or a marked support zone below. You want price to come to you. Never chase a candle that has already run far from the EMA; you'd be buying expensive with a huge stop.

                3) TRIGGER (when). At the pullback zone, wait for evidence the trend is resuming before entering — e.g. a bullish candle that closes back UP off the zone/EMA. That confirmation stops you from catching a falling knife if the pullback turns into a reversal.

                4) FUNDAMENTAL ALIGN (filter). Prefer trades where the rate-story (Chapter 2) backs your direction, and skip trades into a major news event (Chapter 2). Confluence of trend + fundamentals + level is your A+ setup.

                If price never pulls back to your zone, you simply don't trade — missing a trade costs nothing; forcing a bad one costs money. Write this setup as one sentence you could hand to a stranger. If you can't, you don't yet have a setup.

                Two refinements bring you closer to what actually has edge. RANGE FILTER: when the 50 EMA is flat and price keeps slicing back and forth through it, the market is ranging — trend-following bleeds here, so stand aside until a clear trend resumes. DIVERSIFY: run the SAME rules across a few majors (e.g. EUR/USD, GBP/USD, USD/JPY, AUD/USD); at any moment some trend while others chop, so a winner in one offsets the chop in another. But mind correlation (Chapter 5) — EUR/USD and GBP/USD move together, so treat highly-correlated positions as a single risk, not separate bets.
                """,
                keyPoints: [
                    "Trade EUR/USD on H4/Daily — clean, slow, low-noise.",
                    "Trend filter (50 EMA) sets longs-only / shorts-only / no-trade.",
                    "Enter on PULLBACKS to the EMA/support — never chase an extended candle.",
                    "Wait for a confirmation candle before entering (don't catch a falling knife).",
                    "Prefer trades aligned with fundamentals; avoid news. No setup = no trade.",
                    "Skip ranges (flat EMA); diversify the SAME rules across a few majors (mind correlation)."
                ]
            ),
            Lesson(
                id: 2,
                title: "Stops, targets & letting winners run",
                body: """
                Your exit rules ARE your edge, because they create the small-loss / big-win asymmetry. Decide all of this BEFORE you enter, while you're calm.

                STOP-LOSS: place it beyond the structure that would prove your idea wrong — for a long on a pullback, just below the pullback's swing low (and ideally below the EMA). If price trades there, the trend read failed; take the small loss without argument. The cardinal rule: NEVER widen a stop to avoid being stopped out. That single bad habit turns small planned losses into account-ending ones.

                EXITS — two valid styles:
                • FIXED target at a set risk-to-reward of at least 1:2 (e.g. risk 30 pips to make 60+). Simple, easy to backtest, and you bank the win mechanically.
                • TRAILING stop: as price makes new higher-lows, move your stop up under each one. This lets a strong trend run for a 1:5, 1:8, even bigger winner — these outliers are what make trend-following profitable. The cost: you give back some open profit when the trend finally turns, and you'll exit below the exact top. That's the unavoidable price of catching big moves; accept it.

                Many traders combine both: take partial profit at 1:2 to lock in a win, then trail the rest to chase a big runner. Whatever you choose, the non-negotiable is that your AVERAGE WINNER must be clearly larger than your average loser. Protect that shape above everything — it's the whole reason the strategy works.
                """,
                keyPoints: [
                    "Set stop beyond the swing that invalidates the idea — and NEVER widen it.",
                    "Exit via fixed R:R (≥1:2) OR a trailing stop to ride trends.",
                    "Trailing captures the rare huge winners that make the edge profitable.",
                    "Trailing means giving back some profit at the turn — that's the cost.",
                    "Average winner MUST clearly exceed average loser."
                ]
            ),
            Lesson(
                id: 3,
                title: "Worked example: one full trade, start to finish",
                body: """
                Let's run the rules on a realistic EUR/USD long so you see exactly how it fits together.

                CONTEXT: On the Daily, EUR/USD is above a rising 50 EMA — uptrend, longs only. The rate-story leans Euro-positive (the ECB is hawkish), so fundamentals agree. No major news for two days. Account = $2,000, risking 1%.

                SETUP: Price rallies, then pulls back over a few days toward the 50 EMA near a prior support zone at 1.0900. You don't chase — you wait. A bullish Daily candle then closes back up at 1.0925, off the zone. That's your trigger.

                THE TRADE: Entry 1.0925. Stop just below the pullback low/EMA at 1.0890 → risk = 35 pips. Target at a 1:2 minimum → 70 pips → 1.0995 (you also note resistance near 1.1010 as a place to trail toward).

                SIZE (from Chapter 5): risk 1% of $2,000 = $20. With a 35-pip stop and ~$10/pip per standard lot, lot size = $20 ÷ (35 × $10) = 0.057 → about 0.05 lots. (At 0.05 lots, 1 pip ≈ $0.50, so a 35-pip stop ≈ $17.5 risk. Good.)

                OUTCOME A (target hit): price trends up to 1.0995, +70 pips, +$35 (about +1.75R). Logged as a win.
                OUTCOME B (stopped): price breaks the zone to 1.0890, −35 pips, −$17.5 (−1R). A small, planned loss — a GOOD trade, because you followed the rules.
                OUTCOME C (trailed a runner): instead of a fixed target you trail under each higher-low; the trend runs to 1.1100. You exit ~1.1080 → +155 pips, ~+4.4R. THIS is the winner that pays for many losers.

                Notice what made it work: you only acted in the trend's direction, at a level, with confirmation, sized at 1%, with the stop set first and never moved. That repeatable process — not a prediction — is the entire game.
                """,
                keyPoints: [
                    "Full sequence: context → pullback → confirmation → entry → preset stop & target → size at 1%.",
                    "Risk is fixed first ($20 = 1%); lot size is derived from the 35-pip stop (~0.05 lots).",
                    "A rule-following loss (−1R) is still a GOOD trade.",
                    "Trailing a runner (+4.4R) is what pays for the small losers.",
                    "It's a repeatable process, not a prediction."
                ]
            ),
            Lesson(
                id: 4,
                title: "Managing the open trade",
                body: """
                Once you're in a trade with your stop and target set, the job shifts from analysis to MANAGEMENT — and the main skill is NOT micromanaging. Most damage after entry is self-inflicted: closing winners early out of fear, or moving the stop away out of hope. Decide your management rules in advance and let them run.

                The legitimate tools:
                • BREAK-EVEN stop — after price moves about 1R in your favour, move the stop to your entry price, making the trade risk-free. The trade-off: a normal pullback can now stop you at break-even right before the trade works, so it slightly lowers your win rate. It's optional — test whether it actually helps your numbers (Chapter 6).
                • PARTIAL profit — bank part of the position at, say, 1:2, then let the rest run with a trailing stop. You lock in a win AND keep upside on a big trend. Many trend-followers like this: it smooths the equity curve and makes holding runners psychologically easier.
                • TRAILING stop — move the stop up under each new higher-low to ride a trend as far as it goes.
                • PYRAMIDING (advanced) — adding to a winning position as the trend extends. Powerful but easy to misuse: only add with the trend, move all stops together, and never let TOTAL risk exceed your plan's limit.

                The non-negotiables never change: never widen the original stop, and never close a winner early just because you're nervous. And remember — break-even and partials CHANGE your expectancy, so they're part of the strategy, not afterthoughts. Backtest the exact version of the rules you intend to trade.
                """,
                keyPoints: [
                    "After entry, manage by rules — don't micromanage out of fear or hope.",
                    "Break-even stop removes risk but can stop you early; test if it helps.",
                    "Partials at 1:2 + trail the rest = locked win plus upside, smoother curve.",
                    "Pyramiding is advanced — only with the trend, total risk capped.",
                    "Never widen the stop or cut a winner early; backtest your exact management rules."
                ]
            ),
            Lesson(
                id: 5,
                title: "When trend-following fails — and how to survive it",
                body: """
                Every strategy has a worst environment, and an honest course names it up front — because that's exactly when people quit, usually right before it pays off.

                Trend-following's enemy is the RANGING, choppy market. When price oscillates sideways with no direction you get chopped up repeatedly: you buy a "pullback" that keeps falling, or a false break stops you out, again and again. These WHIPSAWS produce strings of small losses, and ranging conditions can last weeks or even months. Combined with the naturally LOW win rate, trend-following can feel awful for long stretches — flat or drawing down while you follow every rule correctly. That emotional pain, not bad analysis, is why most people abandon it (and then watch it work for whoever stayed).

                How to survive its bad season:
                1. RANGE FILTER — your biggest defence. When the 50 EMA is flat and price keeps crossing it, you're in the failure regime: trade less or not at all until a clear trend returns. Never force trend trades into a range.
                2. SMALL, FIXED RISK — at 1% per trade, even 10–12 losses in a row is only a ~10–12% drawdown: uncomfortable but survivable and recoverable. This is why Chapter 5 exists.
                3. DIVERSIFY — running the rules across a few uncorrelated markets means a trend in one can carry you while another chops.
                4. THINK IN THE SERIES — your edge lives over hundreds of trades; a bad month is a sample, not a verdict.
                5. JOURNAL — proof you're still following your rules is what gives you conviction to hold through a drawdown instead of panic-switching strategies.

                Knowing the failure mode IN ADVANCE is the whole point: a drawdown you expected is just a cost of doing business; a drawdown you didn't expect is what makes you quit. Plan for the bad season and you'll still be standing for the good one.
                """,
                keyPoints: [
                    "Trend-following's weakness is ranging/choppy markets — whipsaws and long drawdowns.",
                    "Low win rate + chop feels awful; that emotional pain (not analysis) makes people quit.",
                    "Defences: range filter, fixed 1% risk, diversify, think in the series, journal.",
                    "A 10–12 loss streak at 1% is only ~10–12% — survivable by design.",
                    "Expect the bad season in advance — that's what lets you stay for the good one."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "Which approach has the strongest documented evidence across markets and decades?",
                options: ["Trading the news", "Trend-following / momentum", "Random entries", "Maximising trade count"],
                correctIndex: 1, explanation: "Time-series momentum (trend-following) is documented across many markets over decades."),
            QuizQuestion(id: 1, prompt: "What is the source of the trend-following edge?",
                options: ["A very high win rate", "Asymmetry: small losses and large winners", "Never being wrong", "Constant trading"],
                correctIndex: 1, explanation: "Win rate is often under 50%; the edge is cutting losers small and letting winners run big."),
            QuizQuestion(id: 2, prompt: "In the plan, when do you enter a long in an uptrend?",
                options: ["Chasing an extended candle far above the EMA", "On a pullback to the EMA/support, after a confirmation candle", "At random", "Only at the weekly open"],
                correctIndex: 1, explanation: "Wait for price to pull back to you, then a confirmation candle — don't chase or catch a falling knife."),
            QuizQuestion(id: 3, prompt: "In the worked example, how was the 0.05 lot size decided?",
                options: ["It felt right", "From the 1% risk ($20) divided by the 35-pip stop × pip value", "It's always 0.05", "From the leverage"],
                correctIndex: 1, explanation: "Risk is fixed at 1%; size = riskAmount ÷ (stop pips × pip value). The stop distance drives it."),
            QuizQuestion(id: 4, prompt: "What must you NEVER do with your stop-loss?",
                options: ["Set it before entering", "Trail it in your favour", "Widen it to avoid being stopped out", "Place it beyond the swing"],
                correctIndex: 2, explanation: "Widening a stop to dodge a loss turns small planned losses into account-killers.")
        ]
    )

    // MARK: - Chapter 5

    static let chapter5 = Chapter(
        id: 5,
        title: "The Real Edge: Risk & Expectancy",
        subtitle: "The math that keeps you profitable and alive — with worked numbers.",
        icon: "shield.lefthalf.filled",
        lessons: [
            Lesson(
                id: 0,
                title: "Expectancy — the only equation that matters",
                body: """
                A strategy makes money if and only if it has positive EXPECTANCY — the average profit (or loss) you can expect PER TRADE over the long run. The formula:

                Expectancy = (Win% × Average Win) − (Loss% × Average Loss)

                WORKED EXAMPLE. Suppose your trend-following stats over 100 trades are: win rate 40%, average win $300, average loss $100.
                = (0.40 × $300) − (0.60 × $100)
                = $120 − $60 = +$40 per trade.
                Over those 100 trades that's about +$4,000 — and you were WRONG 60% of the time. That's the whole point: a low win rate is completely fine if your winners are big enough relative to your losers.

                Compare a "high win rate" trap: 70% win rate, but average win $50 and average loss $200 (you let losers run and cut winners — the natural human instinct).
                = (0.70 × $50) − (0.30 × $200) = $35 − $60 = −$25 per trade. You win most trades and still go broke. This is exactly how disciplined-looking beginners blow up.

                Two lessons fall out of this. First, NEVER judge a strategy (or yourself) by the last trade or even the last ten — judge by expectancy over a large sample. Second, the two levers you control are win rate and the win/loss SIZE ratio (your R:R). Trend-following deliberately trades a lower win rate for a much bigger win/loss ratio — and the math rewards it. Internalise this equation and most "should I take this trade?" questions answer themselves.
                """,
                keyPoints: [
                    "Expectancy = (Win% × AvgWin) − (Loss% × AvgLoss) = avg profit per trade.",
                    "Worked: 40% win, $300/$100 → +$40/trade, profitable while wrong 60% of the time.",
                    "High win rate with big losers (70%, $50/$200) loses money — the classic blow-up.",
                    "Judge by expectancy over a large sample, never by one trade.",
                    "You control win rate and win/loss size ratio (R:R) — trend-following trades the former for the latter."
                ]
            ),
            Lesson(
                id: 1,
                title: "The 1% rule & position sizing (worked)",
                body: """
                Risk a small, FIXED fraction of your account per trade — 1% is the standard, 0.5% is even safer. "Risk" means the dollars you lose if your stop is hit. At 1% risk, a single loss costs 1% of your balance, and you could lose 20 trades in a row and still keep ~80% of your account. Survival is what lets a positive edge compound.

                Position size is CALCULATED, never guessed:
                Lot size = (Account × Risk%) ÷ (Stop distance in pips × pip value per lot)

                WORKED EXAMPLE. Account $5,000, risk 1% = $50. Your setup needs a 25-pip stop. EUR/USD pip value ≈ $10 per standard lot.
                Lot size = $50 ÷ (25 × $10) = $50 ÷ $250 = 0.20 lots.
                Check: at 0.20 lots, 1 pip ≈ $2; a 25-pip stop ≈ $50 = exactly your 1%.

                The crucial consequence: the STOP DISTANCE drives the size, not the other way around. If the same setup needed a wider 50-pip stop, the size would HALVE to 0.10 lots to keep risk at $50. A wider stop never means more risk — it means a smaller position. (The app's Risk Calculator does this instantly; do it before every trade.)

                And know the RECOVERY MATH, because it's brutally asymmetric: lose 10% and you need +11% to recover; lose 25% → +33%; lose 50% → +100%; lose 80% → +400%. Big losses dig a hole that's mathematically punishing to climb out of, while small fixed losses keep you in the shallow, recoverable zone. This one habit — fixed 1% risk with calculated size — is the single biggest difference between traders who last years and those who blow up in weeks.
                """,
                keyPoints: [
                    "Risk a fixed 1% (or 0.5%) of the account per trade.",
                    "Lot size = (Account × Risk%) ÷ (Stop pips × pip value) — calculated, never guessed.",
                    "Worked: $5k, 1% = $50, 25-pip stop → 0.20 lots.",
                    "Stop distance drives size; a wider stop → SMALLER position (risk stays 1%).",
                    "Recovery is asymmetric: −50% needs +100%. Keep losses small."
                ]
            ),
            Lesson(
                id: 2,
                title: "Drawdown, correlation & daily limits",
                body: """
                Even a great, positive-expectancy strategy has losing streaks, called DRAWDOWN. With a sub-50% win rate (normal for trend-following), strings of 5–8 losses in a row WILL happen eventually — that's just statistics, not a broken strategy. Expect them, size for them (the 1% rule means even 8 straight losses is only ~8%), and don't abandon a tested edge because of a normal losing run.

                The CORRELATION trap catches many. Many pairs move together because they share a currency. Going long EUR/USD, GBP/USD AND AUD/USD simultaneously isn't three 1% trades — it's effectively ONE ~3% bet that the Dollar falls, because they tend to move as a pack. If the Dollar rallies, all three lose at once. Rule: treat correlated positions as a single risk, and cap your TOTAL open risk (e.g. no more than 2–3% across all trades at any time).

                Finally, set hard LIMITS that protect you from yourself. A maximum loss per day and per week — for example, stop trading for the day after 3 losing trades or after you're down 3%. When you hit the limit, you are DONE for that period, no exceptions, no "just one more to win it back". These limits protect two things: your capital, and your mindset — because the real damage happens when a frustrated trader abandons the rules after a bad run and turns a small, normal drawdown into a catastrophe. The limit is a circuit-breaker against your own worst impulses.
                """,
                keyPoints: [
                    "Drawdown (losing streaks) is normal — 5–8 losses in a row will happen; size for it.",
                    "Correlated pairs (EUR/USD, GBP/USD, AUD/USD) are ONE bet — don't stack hidden risk.",
                    "Cap TOTAL open risk (e.g. 2–3% across all positions).",
                    "Set a hard daily/weekly max loss and STOP when hit — no exceptions.",
                    "Limits protect capital AND your decision-making after losses."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "What is the expectancy formula?",
                options: ["Win% − Loss%", "(Win% × AvgWin) − (Loss% × AvgLoss)", "AvgWin ÷ AvgLoss", "Trades × spread"],
                correctIndex: 1, explanation: "Expectancy = (Win% × Average Win) − (Loss% × Average Loss): expected profit per trade."),
            QuizQuestion(id: 1, prompt: "A 70% win rate with $50 average wins and $200 average losses has expectancy of:",
                options: ["+$35/trade (profitable)", "−$25/trade (losing)", "$0", "Can't tell"],
                correctIndex: 1, explanation: "(0.7×50) − (0.3×200) = 35 − 60 = −$25. High win rate + big losers still loses."),
            QuizQuestion(id: 2, prompt: "$5,000 account, 1% risk, 25-pip stop, ~$10/pip per lot. Position size?",
                options: ["2.0 lots", "0.20 lots", "0.02 lots", "1.0 lot"],
                correctIndex: 1, explanation: "$50 ÷ (25 × $10) = 0.20 lots. The stop distance drives the size."),
            QuizQuestion(id: 3, prompt: "Long EUR/USD, GBP/USD and AUD/USD at once is essentially:",
                options: ["Three independent trades", "One ~3% correlated bet against the USD", "A hedge", "Risk-free"],
                correctIndex: 1, explanation: "They're correlated, so it's really one big USD bet — your real risk is multiplied."),
            QuizQuestion(id: 4, prompt: "Why set a hard daily/weekly max-loss limit?",
                options: ["Brokers require it", "To protect capital AND stop you trading emotionally after losses", "To increase trade count", "It boosts win rate"],
                correctIndex: 1, explanation: "It's a circuit-breaker against turning a normal drawdown into a disaster after a bad run.")
        ]
    )

    // MARK: - Chapter 6

    static let chapter6 = Chapter(
        id: 6,
        title: "Proving Your Edge",
        subtitle: "Back- and forward-testing — turn a guess into a measured edge.",
        icon: "testtube.2",
        lessons: [
            Lesson(
                id: 0,
                title: "Why you must test, not trust",
                body: """
                A strategy that "looks good" on a few charts is worthless as evidence. Your brain is a world-class hindsight machine: scroll back over any chart and you'll vividly see the winning trades and skate right past the losers, the false signals, and the chop. Every strategy looks brilliant in hindsight. The only way to know whether your rules ACTUALLY make money is to TEST them over a large sample and look at the real numbers.

                This is the single step that separates the small minority who make it from the majority who don't — and it's the step almost everyone skips. The typical losing path is: watch some videos, get excited, fund a live account, and trade a strategy whose expectancy they have never once measured. When it loses they blame the market, the broker, "manipulation" — anything but the fact that they never checked if the thing worked. You are not going to do that.

                Testing has two stages, and you need both. BACKTESTING runs your exact rules against PAST data to get a fast, large sample. FORWARD-TESTING (next lesson's focus) runs them on a demo account going FORWARD in real time, which catches things backtests miss — real spreads, real execution, and the real emotions of waiting and pulling the trigger. Both produce the one number that decides everything: your expectancy (Chapter 5) over many trades, after costs.
                """,
                keyPoints: [
                    "Hindsight makes every strategy look great — that's not evidence.",
                    "Skipping testing is exactly what most losing traders do.",
                    "Test in two stages: backtest (past data) + forward-test (demo, real time).",
                    "The output that matters: expectancy over a large sample, after costs."
                ]
            ),
            Lesson(
                id: 1,
                title: "How to backtest honestly",
                body: """
                Backtesting by hand is simple and powerful: open a chart, scroll to the past, hide the future (cover the right side or use a bar-replay tool), and step forward one candle at a time applying your EXACT rules. Every time your rules would have triggered, record the trade — entry, stop, target, and outcome — as if it were live. Do at least 100 trades; anything less is noise, not a sample.

                Guard against the three classic ways people fool themselves:
                • HINDSIGHT BIAS — the cardinal sin. You must decide using only what was visible AT THAT MOMENT, never what you can see happened next. Bar-replay tools enforce this; if you scroll manually, be ruthlessly honest.
                • CURVE-FITTING (over-optimisation) — endlessly tweaking parameters (try a 47 EMA! a 53!) until the past looks perfect. A strategy tuned to fit history's every wiggle reliably falls apart on new data. Keep rules simple and robust; if it only works on one magic number, it doesn't work.
                • IGNORING COSTS — subtract the spread (and commission/slippage) from EVERY trade. A strategy that's profitable before costs and a loser after is, in reality, a losing strategy. This kills most high-frequency "scalping" ideas.

                Log every trade in a spreadsheet, then compute the numbers that matter: number of trades, win rate, average win, average loss, EXPECTANCY, and your worst peak-to-trough losing run (max DRAWDOWN). Now you've replaced "I think this works" with evidence — including how painful the drawdowns get, so you know what you must be able to sit through.
                """,
                keyPoints: [
                    "Step bar-by-bar applying exact rules; log 100+ trades like they were live.",
                    "Hindsight bias: decide only on what was visible at the time.",
                    "Curve-fitting: don't over-tune to the past; keep rules simple and robust.",
                    "Always subtract costs — before-cost profits are fiction.",
                    "Compute trades, win rate, avg win/loss, expectancy, and max drawdown."
                ]
            ),
            Lesson(
                id: 2,
                title: "Forward-test on demo — the honest gate to live",
                body: """
                A backtest can still flatter you (subtle hindsight, an unusually kind period). FORWARD-TESTING removes those by running your exact rules on a DEMO account in REAL time — real spreads, real delays, and the real psychology of waiting for setups and pulling the trigger with "money" on the line. Do it over a meaningful sample: weeks to a few months and dozens of trades, not three lucky days.

                This is the honest GATE to real money, and the rule is strict: go live ONLY when, on demo, you have BOTH (a) positive expectancy over a decent sample, AND (b) evidence you actually FOLLOWED your rules — not a couple of lucky outlier trades that flatter the average. Use the app's Journal to track exactly this.

                Why so strict? Because if you can't be consistent and positive on DEMO — where there's no real fear — you will be worse with real money, not better. Real cash adds fear and greed that make you hesitate, cut winners, and break rules. People who skip this gate are simply paying the market tuition to learn what a free demo would have taught them.

                This is the opposite of how most beginners behave, and that's precisely why most lose. Testing first is not the slow path — it's the FAST one, because it stops you donating your capital to the market while you're still figuring out whether you even have an edge. Prove it costs nothing; skipping it costs your account.
                """,
                keyPoints: [
                    "Forward-test the EXACT rules on demo, in real time, over weeks/dozens of trades.",
                    "Go live only with positive expectancy AND proven rule-following (use the Journal).",
                    "Can't be consistent on demo → real money will be worse (fear/greed).",
                    "Testing first is the FAST path — it stops you funding your own learning curve."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "Why isn't 'it looks good on a few charts' real evidence?",
                options: ["Charts are always wrong", "Hindsight makes us see winners and skip losers", "Past data doesn't exist", "It actually is enough"],
                correctIndex: 1, explanation: "Hindsight bias makes any strategy look great; only a tested sample reveals the truth."),
            QuizQuestion(id: 1, prompt: "What is curve-fitting?",
                options: ["Drawing trendlines", "Over-tuning parameters to the past so it fails on new data", "A type of order", "Testing with costs"],
                correctIndex: 1, explanation: "Over-optimising to historical wiggles reliably breaks on live data — keep rules simple and robust."),
            QuizQuestion(id: 2, prompt: "Roughly how many trades make a meaningful backtest?",
                options: ["About 5", "At least ~100", "Exactly 2", "It doesn't matter"],
                correctIndex: 1, explanation: "Small samples are noise — aim for 100+ trades to trust the numbers."),
            QuizQuestion(id: 3, prompt: "What must be subtracted from every backtested trade?",
                options: ["Nothing", "Trading costs (spread/commission/slippage)", "Your win rate", "The trend"],
                correctIndex: 1, explanation: "Ignoring costs makes results fiction — a before-cost winner can be an after-cost loser."),
            QuizQuestion(id: 4, prompt: "When is it appropriate to trade live with real money?",
                options: ["Immediately, to feel real emotion", "After positive expectancy AND proven rule-following on demo", "After one big demo win", "Never"],
                correctIndex: 1, explanation: "Demo consistency with positive expectancy and rule-following is the honest gate to live.")
        ]
    )

    // MARK: - Chapter 7

    static let chapter7 = Chapter(
        id: 7,
        title: "Psychology & Discipline",
        subtitle: "You are the variable that makes or breaks a proven edge.",
        icon: "brain.head.profile",
        lessons: [
            Lesson(
                id: 0,
                title: "Think in probabilities, not single trades",
                body: """
                Once you have a tested edge, the thing most likely to destroy it is YOU — specifically fear and greed. FEAR makes you cut winners early ("lock it in before it's gone"), skip valid setups after a loss, hesitate, and freeze. GREED makes you over-size, hold past your target hoping for more, move stops, and chase trades that already left. Both feel completely rational in the moment. Both wreck your expectancy.

                The antidote is a genuine mental shift: think in terms of a SERIES of trades, not any single one. Your edge plays out over hundreds of trades, exactly like a casino's small edge plays out over thousands of hands. The casino doesn't celebrate or panic over one hand — it knows the math wins over volume. Any INDIVIDUAL trade is close to random: with a sub-50% win-rate strategy, the most likely outcome of the very next trade is a loss, and that's totally fine.

                This reframes wins and losses completely. A trade that followed your rules and lost is a GOOD trade — you executed your edge correctly and variance went the other way. A trade that broke your rules and won is a BAD trade — you got rewarded for bad behaviour, which trains you to repeat it until it eventually costs you dearly. Detach your self-worth and your mood from any single outcome; you only control your execution, so that's the only thing worth judging. Traders who internalise this stop tilting, stop revenge-trading, and finally let their edge work.
                """,
                keyPoints: [
                    "Fear and greed, not bad analysis, destroy most tested edges.",
                    "Think in a SERIES of trades — the edge works over hundreds, like a casino.",
                    "Any single trade is near-random; the next one is likely a loss, and that's fine.",
                    "A rule-following loss is a GOOD trade; a rule-breaking win is a BAD trade.",
                    "You only control execution — judge yourself on that, not the outcome."
                ]
            ),
            Lesson(
                id: 1,
                title: "The four account-killers (and how to stop them)",
                body: """
                Four emotional behaviours destroy more accounts than any bad analysis ever could. Name them so you can catch yourself in the act.

                • OVER-TRADING — taking mediocre, off-plan trades out of boredom or a need to "be doing something". FIX: only your tested setup counts; set a hard cap on trades per day; accept that waiting IS the job.
                • REVENGE TRADING — after a loss, immediately jumping back in (often bigger) to "win it back". This is how a 1% loss becomes a 10% disaster in an afternoon. FIX: after a loss, step away from the screen; never increase size to recover; honour your daily loss limit.
                • MOVING STOPS — widening a stop as price approaches because you "feel" it'll come back. It sometimes does, which is the trap — it rewards the habit until the one time it doesn't and takes a huge chunk of your account. FIX: the stop is SACRED once set; you may only ever move it in your favour (trailing).
                • OVER-SIZING — risking 5%, 10%, "just this once" on a setup that feels certain. There are no certain trades. FIX: risk is ALWAYS a fixed 1%, computed by the calculator, no exceptions for "high-conviction" ideas.

                Notice that every one of these is EMOTIONAL, not analytical. That's the deep lesson of trading psychology: the gap between a losing trader and a consistent one is almost never a better indicator or a secret pattern — it's discipline. The rules in this app are easy to understand and hard to follow, and following them under pressure is the actual skill.
                """,
                keyPoints: [
                    "Over-trading → only your tested setup; cap trades/day; waiting is the job.",
                    "Revenge trading → step away after a loss; never size up to recover.",
                    "Moving stops → the stop is sacred; only ever trail it in your favour.",
                    "Over-sizing → risk is always a fixed 1%, no 'high-conviction' exceptions.",
                    "All four are emotional; discipline (not a new indicator) is the real edge."
                ]
            ),
            Lesson(
                id: 2,
                title: "Journal: grade process, not profit",
                body: """
                You cannot improve what you don't measure, and memory lies — it remembers your good calls and quietly edits out the bad ones. A JOURNAL fixes that. For every trade record: a screenshot of the setup, WHY you entered (which rule), your stop and target, the planned R:R, the result, and — the most important field — whether you FOLLOWED YOUR PLAN (yes/no), kept entirely separate from whether you won or lost. The app's Journal captures exactly this and tracks your win rate, average R:R, and plan-adherence for you.

                Then REVIEW weekly. Patterns jump out fast once it's written down: maybe you lose most when you trade against the higher-timeframe trend; maybe your rule-breaking trades have a far worse expectancy than your rule-following ones; maybe you over-trade on Fridays or right after a loss. The journal converts vague feelings of "bad luck" into specific, fixable mistakes you can actually fix.

                Grade yourself on PROCESS — did I follow my rules? — not on profit. This sounds backwards but it's the key to the whole thing: good process with bad luck still wins over time, while bad process with good luck ALWAYS ends badly (the lucky wins just delay and enlarge the eventual blow-up). Process is the only thing you control, so it's the only fair and useful thing to judge. Aim to keep your plan-adherence above 80–90%; if your process is clean and your tested edge is real, the profit takes care of itself over the series.
                """,
                keyPoints: [
                    "Journal every trade: screenshot, reason, stop/target, R:R, result, plan-followed?",
                    "Review weekly — it turns 'bad luck' into specific, fixable patterns.",
                    "Grade PROCESS (rule-following), not profit.",
                    "Good process + bad luck wins long-term; bad process + good luck always ends badly.",
                    "Target 80–90%+ plan-adherence; profit follows a clean process + real edge."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "How should you think about any single trade?",
                options: ["All-or-nothing", "As one of a long series where the edge plays out", "As a chance to get rich quick", "As proof you're right"],
                correctIndex: 1, explanation: "Edges work over hundreds of trades; any single one is near-random — think like a casino."),
            QuizQuestion(id: 1, prompt: "A trade that followed your tested plan but hit its stop is:",
                options: ["A bad trade", "A good trade (correct process)", "Proof the plan is broken", "A reason to revenge trade"],
                correctIndex: 1, explanation: "You executed your edge correctly; variance went the other way. That's a good trade."),
            QuizQuestion(id: 2, prompt: "Which is one of the four 'account-killers'?",
                options: ["Using a fixed stop", "Revenge trading after a loss", "Journaling trades", "Trading with the trend"],
                correctIndex: 1, explanation: "Revenge trading — jumping back in (often bigger) to win back a loss — is a classic killer."),
            QuizQuestion(id: 3, prompt: "Once your stop is set, the only acceptable move is:",
                options: ["Widen it as price approaches", "Move it in your favour (trail)", "Remove it", "Move it every candle"],
                correctIndex: 1, explanation: "The stop is sacred — never widen it; you may only trail it in profit."),
            QuizQuestion(id: 4, prompt: "In your journal, the most important thing to grade is:",
                options: ["Profit only", "Whether you followed your plan (process)", "How you felt", "The spread"],
                correctIndex: 1, explanation: "Grading process, not profit, is what actually produces long-term improvement.")
        ]
    )

    // MARK: - Chapter 8

    static let chapter8 = Chapter(
        id: 8,
        title: "Your Plan & The Path to Live",
        subtitle: "Turn everything into a repeatable routine — and a realistic timeline.",
        icon: "list.bullet.clipboard.fill",
        lessons: [
            Lesson(
                id: 0,
                title: "Your one-page trading plan",
                body: """
                Everything in this app converges here: a written, one-page PLAN you read before every session. Trading without a written plan is just gambling with extra steps — the plan is what turns a collection of rules into repeatable behaviour you can actually follow under pressure and measure afterward.

                Your plan must state, concretely:
                • MARKET & TIMEFRAME — e.g. EUR/USD on the H4/Daily.
                • ENTRY SETUP in one sentence — e.g. "In the direction of the 50 EMA trend, buy/sell a pullback to the EMA or a key level after a confirmation candle."
                • STOP rule — beyond the pullback swing; never widened.
                • EXIT rule — fixed 1:2+ R:R, or trail under higher-lows (or partial at 1:2 then trail).
                • RISK — 1% per trade, sized with the calculator.
                • LIMITS — max trades/day, max daily/weekly loss.
                • SESSIONS & NEWS — which hours you trade; high-impact events you'll sit out.

                A simple plan you actually OBEY beats a "perfect" plan you ignore — keep it short enough to follow when you're tired, bored, or rattled after a loss. The plan also makes decisions automatic: when a trade idea doesn't fit it, you don't trade, full stop, no debate. Build and store yours in the app's Trading Plan tool and re-read it at the start of every session.
                """,
                keyPoints: [
                    "A written plan turns rules into repeatable, measurable behaviour.",
                    "Specify: market/timeframe, entry, stop, exit, risk %, limits, sessions, news.",
                    "Entry must fit in one sentence; the whole plan on one page.",
                    "A plan you obey beats a perfect plan you ignore.",
                    "Doesn't fit the plan = no trade, automatically. Re-read it every session."
                ]
            ),
            Lesson(
                id: 1,
                title: "Realistic expectations & the ramp to live",
                body: """
                Be brutally honest with yourself about the timeline, because false expectations cause people to over-leverage and quit. Reaching consistent profitability typically takes MANY MONTHS TO A FEW YEARS of deliberate practice — learning, testing, journaling, and slowly fixing your own behaviour. Anyone promising you riches in weeks is selling a dream, a course, or a scam. Treat the first year as tuition-light skill-building, not income.

                The sane RAMP, in order:
                1. LEARN the framework (this app) and commit to ONE strategy.
                2. BACKTEST it (100+ trades) until you know its expectancy and worst drawdown.
                3. FORWARD-TEST on demo until expectancy is positive AND you follow your rules.
                4. GO LIVE with the SMALLEST size your broker allows (micro/cent, 0.01 lots). Real money introduces real emotion — make that lesson cheap.
                5. SCALE UP SLOWLY, increasing size only as your consistency holds across more trades. Expect drawdowns the entire way — they never stop, you just learn to sit through them.

                And calibrate your return expectations. Realistic results are MODEST and LUMPY — good months, flat months, losing months — not a smooth doubling every month like the ads imply. Professionals measure success in steady single/low-double-digit percentage growth over a year while strictly controlling drawdown, and they treat trading like a business with costs, risk limits, and a long horizon — not a lottery ticket. The traders who are still around in five years are simply the ones who protected their capital long enough to get good.
                """,
                keyPoints: [
                    "Consistency takes months-to-years — ignore 'quick riches' entirely.",
                    "Ramp: learn → backtest → demo (forward-test) → tiny live → scale slowly.",
                    "First live size = smallest possible; make the emotional lesson cheap.",
                    "Returns are modest and lumpy, not a smooth monthly doubling.",
                    "Trade like a business; expect ongoing drawdowns; protect capital above all."
                ]
            ),
            Lesson(
                id: 2,
                title: "Putting it all together — your routine",
                body: """
                Here is the entire app distilled into a routine you repeat for every potential trade. None of it is flashy — the realistic path rarely is.

                BEFORE the session:
                • Re-read your one-page plan (this chapter).
                • Check the economic calendar; note high-impact events to avoid (Ch 2).
                • Read the fundamental rate-story lean for your pair (Ch 2).

                FOR each setup:
                1. BIAS — read the higher-timeframe trend with your 50 EMA / structure (Ch 3). Longs only, shorts only, or no-trade.
                2. SETUP — wait for a pullback to your level/EMA and a confirmation candle (Ch 4). If it isn't there, do NOTHING.
                3. RISK — size the position at 1% from your stop using the calculator; check correlation and total open risk (Ch 5).
                4. EXECUTE — enter, set the stop and target immediately, then leave it alone (Ch 7).
                5. RECORD — journal the trade and grade your process, not the profit (Ch 7).

                WEEKLY: review the journal, find one fixable pattern, and refine.

                That's the whole game, on repeat: a tested edge (Ch 6), risked carefully (Ch 5), executed with discipline (Ch 7), in the direction of the trend and fundamentals (Ch 2–4). Master it on demo, prove positive expectancy, then go live small and scale slowly. Keep learning the macro picture as you go. And above everything else — protect your capital, because surviving the learning curve is what eventually lets a small, real edge compound into real results. Most people never get that far. Do the boring things consistently, and you give yourself the rare honest shot.
                """,
                keyPoints: [
                    "Pre-session: re-read plan, check calendar, read the rate-story.",
                    "Per setup: bias → setup (or nothing) → risk 1% → execute → record.",
                    "Weekly: review the journal and fix one pattern.",
                    "The whole game: tested edge, risked carefully, executed with discipline, with the trend.",
                    "Protect capital and survive the learning curve — that's what compounds the edge."
                ]
            )
        ],
        quiz: [
            QuizQuestion(id: 0, prompt: "What belongs in your one-page trading plan?",
                options: ["Only a profit goal", "Market/timeframe, entry, stop, exit, risk %, limits, sessions, news", "A list of 20 indicators", "Nothing — trade by feel"],
                correctIndex: 1, explanation: "A usable plan defines exactly what, when, how much risk, your limits, and what to avoid."),
            QuizQuestion(id: 1, prompt: "A realistic timeline to consistent profitability is:",
                options: ["A few days", "A week or two", "Many months to a few years", "Instant with leverage"],
                correctIndex: 2, explanation: "It's a skill built over months-to-years of deliberate practice — beware 'quick riches'."),
            QuizQuestion(id: 2, prompt: "When you first go live, you should trade:",
                options: ["The biggest size possible", "The smallest size your broker allows", "Half your account", "Only during news"],
                correctIndex: 1, explanation: "Start tiny — real money brings real emotion, so make that lesson cheap."),
            QuizQuestion(id: 3, prompt: "In the per-setup routine, what comes right after reading your bias?",
                options: ["Increase size", "Wait for the setup (pullback + confirmation) or do nothing", "Trade immediately", "Check social media"],
                correctIndex: 1, explanation: "Bias → then wait for your actual setup; if it isn't there, you do nothing."),
            QuizQuestion(id: 4, prompt: "What is the single most important thing throughout the journey?",
                options: ["Finding the perfect indicator", "Protecting capital so you survive to use your edge", "Trading as often as possible", "Predicting every move"],
                correctIndex: 1, explanation: "Survival is what lets a small, proven edge compound into real results over time.")
        ]
    )
}
