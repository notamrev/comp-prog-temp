# {{USER_NAME}}'s Competitive Programming Track
## 16-Week Roadmap (112 Days) — Real Contest CP

---

## Your Schedule

| | Start | End |
|---|---|---|
| Overall | {{START_DATE}} | {{END_DATE}} |
| Phase 1 — Foundations | {{PHASE1_START}} | {{PHASE1_END}} |
| Phase 2 — Graphs & Intro DP | {{PHASE2_START}} | {{PHASE2_END}} |
| Phase 3 — Advanced DS & DP | {{PHASE3_START}} | {{PHASE3_END}} |
| Phase 4 — Contest-Ready | {{PHASE4_START}} | {{PHASE4_END}} |

Run `/init-cp` to fill this table in (it computes all dates from a single start date) and to reset progress.

---

## Context

This is a genuine competitive-programming pursuit: Codeforces/AtCoder rating, ICPC-style algorithms, real contests — not interview-pattern DSA grinding.

**Inspiration:** github.com/ishaanbuildsthings/leetcode — a serious CP setup tracking thousands of problems across Codeforces/AtCoder/USACO/CSES/SPOJ/etc. with a template library (segment trees, HLD, sparse tables, mo's algorithm, binary lifting, centroid decomposition...). That repo represents years of practice — use it as a north star for *shape* (organize by judge, keep a template library), not as a pace benchmark.

**Where code lives:** This folder is docs/roadmap/dashboard only. Actual contest solutions and algorithm templates go in your coding-practice repo (path configured in `config.json` → `codingRepoPath`, default `../codingPractice/cp`), organized by judge (`codeforces/`, `atcoder/`, `cses/`, `usaco/`) plus a `templates/` folder — mirrors the inspiration repo's `problems/` + `templates/` shape, minus the Next.js/Prisma app layer.

---

## Goals

| Priority | Goal |
|----------|------|
| Primary | Build real algorithmic depth (ICPC-style data structures/algorithms) as a lasting skill, not just interview pattern-matching |
| Milestone | Reach Codeforces **Pupil/Specialist** (1200–1600) by end of the 16 weeks |
| Stretch | Comfortable solving CF Div2 C/D and USACO Gold under contest time pressure |

**Explicitly not the goal in 4 months:** Grandmaster, ICPC World Finals readiness, or matching a multi-year CP veteran's problem count. Real contest rating takes years to push past Expert (1900+) for most people — 4 months of consistent practice is enough to build a strong foundation and a fair, honest rating milestone, not to skip the grind.

---

## Primary Resource Spine

**USACO Guide (usaco.guide)** is the backbone of this plan. It's free, and its Bronze → Silver → Gold → Platinum divisions map almost exactly onto a 16-week progression and onto the algorithm categories this plan covers. Read the relevant division's module before attempting problems in that topic.

Parallel practice pool:
- **CSES Problem Set** (cses.fi/problemset) — clean, well-categorized problems per topic, use to drill each week's topic immediately after reading the USACO Guide module.
- **Codeforces problemset by rating** (codeforces.com/problemset) — filter by rating tag matching current week's target range; this is where contest-simulation practice and rating-relevant problem shapes come from.
- **AtCoder Library Practice Contest** — for clean reference implementations once a data structure is learned (segment tree, DSU, etc.).

---

## Phase 1 — Weeks 1–4: Foundations (Bronze-equivalent)

**Target by end of phase:** comfortable and fast on CF Div2 A/B.

**Topics:**
- Implementation & simulation — careful reading, edge cases, brute force done correctly
- Math basics — modular arithmetic, GCD/LCM, sieve of Eratosthenes, fast exponentiation
- Greedy — exchange argument intuition, sorting-based greedy
- Sorting & searching — custom comparators, binary search on sorted arrays
- Two pointers & sliding window
- Prefix sums & difference arrays
- Basic Union-Find (DSU) — union by rank/size, path compression
- Graph basics — BFS, DFS, connected components, grid traversal

**Cadence:** 1 CSES topic section/week (Introductory Problems → Sorting and Searching), 1 virtual CF Div2 contest/week (untimed practice first two weeks, timed from week 3), upsolve every problem not solved live.

---

## Phase 2 — Weeks 5–8: Graphs & Intro DP (Silver-equivalent)

**Target by end of phase:** stable CF Pupil range (1200+), comfortable with graph shortest-path problems.

**Topics:**
- Dynamic programming intro — 1D/2D DP, knapsack variants, LIS, coin change
- Graph algorithms — Dijkstra, Bellman-Ford, Floyd-Warshall, topological sort
- Binary search on the answer
- Basic number theory — modular inverse, Euler's totient, divisor counting
- Bitmasking basics
- Amortized complexity intuition (why two pointers / monotonic stack are O(n))

**Cadence:** CSES Dynamic Programming + Graph Algorithms sections, 1 timed CF Div2 contest/week, start a running template file for each new data structure/algorithm learned (destined for your coding-practice repo's `templates/` folder).

---

## Phase 3 — Weeks 9–12: Advanced DS & DP (Gold-equivalent)

**Target by end of phase:** CF Specialist range (1400–1600), can implement a segment tree from memory.

**Topics:**
- Advanced DP — bitmask DP, tree DP, interval/range DP, digit DP
- Segment trees — point update/range query, range update/range query (lazy propagation)
- Fenwick tree / Binary Indexed Tree
- Binary lifting + LCA (lowest common ancestor)
- Sqrt decomposition intro
- Euler tour technique for subtree queries

**Cadence:** CSES Range Queries + Tree Algorithms sections, 1–2 timed CF Div2/Div3 contests/week, begin upsolving CF Div2 C/D specifically (not just A/B).

---

## Phase 4 — Weeks 13–16: Contest-Ready (Platinum-intro)

**Target by end of phase:** consistent CF Specialist, comfortable attempting Div2 D under time pressure.

**Topics:**
- Heavy-light decomposition (HLD)
- Sparse tables (RMQ in O(1))
- Mo's algorithm
- String algorithms — KMP, Z-function, string hashing, basic trie
- Centroid decomposition (intro-level, one or two problems)
- Contest strategy — problem triage under time pressure, when to switch problems, partial-credit mindset (subtasks in USACO-style judges)

**Cadence:** 2 virtual contests/week minimum (CF or a real live contest if timing aligns), mandatory upsolving within 48h of each contest, write a short "what went wrong" note after each contest (which problem, why stuck, what pattern was missing).

---

## Diagnosis Framework for Every Contest / Practice Session

1. Read the *entire* problem before coding — constraints first (they tell you the intended complexity).
2. Guess the algorithmic pattern before touching the keyboard.
3. Write pseudocode or the core idea in a comment before implementing.
4. If stuck >15 min on a problem below your current phase's target difficulty, look at the tag/hint, not the editorial — try to re-derive from the tag alone first.
5. After solving (or upsolving), write one sentence: *"This was [pattern] because [key insight], and I missed it because [reason]."* — this sentence is what actually builds pattern recognition, not the raw solve count.

---

## Time Budget

| Activity | Time | Frequency |
|----------|------|-----------|
| USACO Guide module / topic reading | 15–20 min | Daily |
| CSES/CF problem solving | 20–30 min | Daily |
| Virtual/live contest | Full contest length | 1–2x/week |
| Upsolving + "what went wrong" note | 20–30 min | After each contest |
| Template library maintenance | 15 min | Weekly |

This is intentionally light on a normal day (~35–50 min) so it fits alongside other commitments, with the time cost concentrated on contest days.

---

## Tone / Calibration

- This track is allowed to be ambitious — it's a stretch/passion pursuit. Compare against CF rating bands honestly, not against outlier profiles with years of practice.
- Progress here is measured by pattern recognition and rating trend, not raw problem count.

---

*Last updated: {{START_DATE}} (Day 0 of CP track)*
