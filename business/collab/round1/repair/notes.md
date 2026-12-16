# Repair-emphasis plan (round 1, analyst "repair")

**Score:** Y1 after founder +$794 (valid; trough cash $1,552; peak founder 6.3 h/week; 3-yr +$7,885 after founder).

**Business changes:** diagnose-first on a paid $79 visit, credited inside the repair price. Flat-rate menu of seven repairs (battery, brake pads, pads+rotors, alternator, starter, cooling, A/C). Parts bought at cost and sold at a 40% markup. Diagnosis and fix share one visit when the customer pre-authorises a cap (55% of diagnostic requests), with 15% needing a second trip and 30% diagnosis-only. Oil changes dropped (they fail the floor). No paid ads (they lose money at these margins).

**Why:** labour share alone is thin, so parts margin and diagnostic fees carry the contribution. Floor top-ups are charged to the broker ($1,078 in Y1).

**Sourced (links):** Houston battery $150–250 installed and brake pads $150+ per axle, $250+ with rotors ([Groupon Houston](https://www.groupon.com/local/houston/auto-repair-services), [htx-mobile-mechanic](https://htx-mobile-mechanic.vercel.app/services.html)). Visit fees $50–80 ([Thumbtack](https://www.thumbtack.com/tx/houston/mobile-auto-repair/big-eds-mobile-mechanics/service/567111400447467526)). Lead cost $28–45 is a third-party agency range ([source](https://thevalleymarketinggroup.com/blog/auto-repair-shop-google-ads-cost-per-lead-2026/)). Stripe fees and TX 8.25% on parts (via `business/model/v2`).

**Assumed (unsourced):** demand ceiling (40 organic requests/month), conversion and price elasticity, comeback rate 8%, diagnostic time, parts markup, and the diagnose-first split.

**Sensitivity:** organic ceiling at 25 gives −$589, at 60 gives +$2,638. Comeback rate 15% gives −$942. Parts markup 30% gives −$221. Split 70% gives +$314.

**Keep or drop from `business/`:** keep v5's idle-mechanic and no-show fixes, and v2's floor-test structure. Drop oil changes, membership, and paid acquisition.
