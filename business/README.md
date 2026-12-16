# Mobile mechanic dispatch: financial model versions

Each version is one commit. Scripts are self-contained (they import each other from `business/model/`).
Run from `business/model/` with `PYTHONPATH=.`.

- `full.py`: integrated engine (plan, clustering, automation, AI intake, bench, pre-staging, quality, add-ons).
  `run(P, L)`, `make_P()`, `L_of()`, `summary()`.
- `full_mc.py`: Monte Carlo over the uncertain inputs.
- `optimize.py`: optimizer over price, split, bench slack, oil-change cap and partnerships.
- `sharp.py`, `reinvest2.py`, `owner_time.py`, `owner_cost.py`, `parts.py`, `member.py`: base layers.

All uncertain inputs are assumptions unless the model's own notes say they are sourced.

## Versions
- v0: baseline as of this commit (see git log).
