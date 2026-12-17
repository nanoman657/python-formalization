# Savings stack with the model fixed (computation on estimated inputs)

**Trace node**: N39
**Claim**: C17, C18, C19, C20, C21, C22, C23

Question: do harness and workflow changes alone, with Haiku 5.5 fixed, reach more than 85% savings against the $26.9k all-in baseline? The model is `src/execution/stack_model.py`; its derivation is in `evidence/proofs/stack_model.md`. The levers are estimates, not measurements, except where a claim says otherwise.

| run_id | params | metric | export_id |
|---|---|---|---|
| pessimistic | every lever at its low-savings end, $2.0k build | 40.1% savings, $16.1k | `src/execution/stack_model.py` |
| central | every lever at its central value, $1.0k build | 79.6% savings, $5.5k | same |
| optimistic | every lever at its high-savings end, $0.5k build | 92.3% savings, $2.1k | same |

Output of `python3 -I src/execution/stack_model.py` (200,000 draws, seed 1):

```
scenario table (savings %, cost $):
  all levers           pess  40.1% ($16,119)  central  79.6% ($5,479)  opt  92.3% ($2,082)
  without effort cap   pess  37.3% ($16,862)  central  77.4% ($6,090)  opt  90.3% ($2,609)
  without scope trim   pess  40.1% ($16,119)  central  75.7% ($6,530)  opt  89.7% ($2,760)
  neither              pess  37.3% ($16,862)  central  72.9% ($7,284)  opt  86.9% ($3,513)
sensitivity of the central case, one lever moved to its optimistic end:
  agent   ->  84.6%
  effort  ->  82.1%
  proof   ->  80.5%
  model   ->  80.9%
  diff    ->  80.5%
  rework  ->  81.9%
  scope   ->  81.9%
  agent+rework both optimistic ->  86.2%
Monte Carlo (n=200000, seed 1, triangular levers, Dirichlet shares, conc 20):
  all levers     median  76.6  p10  70.1  p90  81.6  P(>85%)  0.71%  P(>75%)  63.3%
  no effort cap  median  73.5  p10  66.2  p90  79.1  P(>85%)  0.07%  P(>75%)  37.9%
  no scope trim  median  72.8  p10  65.6  p90  78.5  P(>85%)  0.02%  P(>75%)  32.7%
  neither        median  69.1  p10  60.9  p90  75.5  P(>85%)  0.00%  P(>75%)  12.1%
```

The scenario table reproduces the figures first reported in conversation (40.1%, 79.6%, 92.3%). The Monte Carlo was lost with its session and is a re-run under the distributions stated in the script, so it differs from the first run: first reported median 76.3%, p10 70.0%, p90 81.2%, P(>85%) 0.4%, P(>75%) 61.7%; re-run median 76.6%, p10 70.1%, p90 81.6%, P(>85%) 0.71%, P(>75%) 63.3%. Both say the same thing: under 1% of draws pass 85%.

Crossing 85% takes the stateless-loop lever at its optimistic end (84.6% alone, so not enough by itself) plus either the mechanical-gate lever at its optimistic end (86.2%) or any other lever moved to its optimistic end. With every lever optimistic and the scope trim at 0.70 the model gives 89.4%. If the rework share of the baseline were 25% instead of 40% (shares 25/25/25/25), the central case drops to 78.7% and the all-optimistic case to 87.6%.
