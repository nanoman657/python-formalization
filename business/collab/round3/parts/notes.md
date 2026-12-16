# parts (round 3): parts layer rebuilt on round-2 free

**Score:** Y1 after founder **$10,854** (before founder $20,975). Valid: true. Min cash $978. Peak founder 43.0 h/month.
**stress_Y1: 284** (like-for-like: base sales schedule and founder hours, inflows x0.6; round-2 free on the same rule: 1,121).
**no_markup_Y1: 5,712** (both markups zero, rerun).

**Changes.** Markup on cost raised to 30% on oil/filter and repair (margin 23%, from 13% and 25%). Parts cost is pre-tax; 8.25% tax is passed through and excluded from revenue. Itemise parts on every invoice. Customer-supplied leakage: share of parts jobs lost = markup (assumed). Wrong-part and misdiagnosis rework (5% repair, 0.5% oil). Parts bought per job with 0.15 h pickup (no stock). Card charged at completion (2.9% + $0.30). $10/month tax filing.

**Choice.** 30/30 maximises the worse of leakage 1x and 2x (9,214, against 9,195 for 25/25 and 8,572 for 40/40). Leakage 0 gives 12,494.

**Waterfall (13/25 markups):** 12,189 to card fee -1,027, leakage -562, rework -1,157, tax filing -288 = 9,155. Moving to 30/30 adds +1,699.

| assumption | verdict | why |
|---|---|---|
| 13%/25% markup as margin | changed | Markup on cost; 13% = 11.5% margin, below sourced 20-30% band |
| Shop parts margin 20-48% | sourced-kept | AutoVitals 20-30% and Shop Owner Weekly 42-48%, mixed sources |
| Fleet accepts markup vs elsewhere | assumed | No outside-vendor survey found; leakage 1x and 2x tested |
| Parts taxable, labour exempt | sourced-kept | Pub 94-113; Houston 8.25% carried from v2 |
| Seller's permit | sourced | Free, 2-3 weeks; lump-sum invoice costs 8.25% on parts (-1,373) |
| Wrong-part loss | assumed | Restocking 15-25% sourced; 50% non-returnable assumed |
| Card fee on parts | assumed | Not re-verified |
| Parts float | changed | Card at completion; ACH float leaves $830 minimum cash |

**Sources.** [Pub 94-113](https://comptroller.texas.gov/taxes/publications/94-113.php); [34 TAC 3.290](https://www.law.cornell.edu/regulations/texas/34-Tex-Admin-Code-SS-3-290); [permit FAQ](https://comptroller.texas.gov/taxes/sales/faq/permit.php); [WickedFile](https://www.wickedfile.com/blogs/fair-parts-markup-percentage-auto-repair/); [Shop Owner Weekly](https://buttondown.com/shopownerweekly/archive/your-parts-matrix-is-probably-18-months-out-of/); [AutoLeap](https://autoleap.com/blog/auto-parts-markup-chart/); [Government Fleet](https://www.government-fleet.com/articles/what-do-municipal-fleets-charge-for-parts-markup); [SlashGear](https://www.slashgear.com/2099661/auto-stores-restocking-fee/).

Files: `model.py`, `sweep.py`, `pick.py`, `result.json`, `sweep.json`.
