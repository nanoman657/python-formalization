# Grounding: reconstructed
"""Savings stack for formalizing CPython with the model fixed at Haiku 5.5.

Reconstructed after the original inline run was lost with its session; the
scenario table reproduces the figures first reported (40.1 / 79.6 / 92.3 %), the
Monte Carlo is a re-run under stated distributions and may differ from the first
one in the last digit or two.

Cost model. baseline = W dollars, split into four components with shares
(proof, model, difftest, rework). Each lever multiplies the cost it touches:
    cost = (p*proof + m*model + d*difftest + r*rework) * agent * effort * scope + build
Levers are the fraction of cost that REMAINS (low-savings end, central, high-savings end).
Every number in LEVERS, SHARES and W is an estimate except where the claims say otherwise.
"""
import random, sys

W = 26_900.0                      # all-in baseline in dollars (estimate; range 6.8k-67k)
SHARES = (0.20, 0.20, 0.20, 0.40) # proof, model, difftest, rework  (guess)
#                 pessimistic  central  optimistic     (fraction remaining)
LEVERS = {
    "agent":   (0.65, 0.40, 0.28),   # stateless generate-verify-repair loop, lean harness, row packs, batch
    "effort":  (0.95, 0.88, 0.75),   # thinking cap (arguably changes the model; optional)
    "proof":   (0.95, 0.80, 0.65),   # automation battery before the LLM
    "model":   (0.90, 0.72, 0.50),   # Python -> Lean mirror transpiler
    "diff":    (0.80, 0.50, 0.35),   # AST-derived difftest generation
    "rework":  (0.80, 0.45, 0.25),   # in-loop mechanical gates
    "scope":   (1.00, 0.81, 0.70),   # drop GUI/REPL/platform rows (policy, not harness)
}
BUILD = (2000.0, 1000.0, 500.0)      # one-off harness build, dollars

def savings(i, drop=(), shares=SHARES, lev=LEVERS, build=BUILD):
    """i = 0 pessimistic, 1 central, 2 optimistic. drop = lever names held at 1.0."""
    g = lambda k: 1.0 if k in drop else lev[k][i]
    p, m, d, r = shares
    c = (p * g("proof") + m * g("model") + d * g("diff") + r * g("rework")) * g("agent") * g("effort") * g("scope")
    return 100.0 * (1.0 - (c + build[i] / W))

def scenarios():
    rows = []
    for name, drop in (("all levers", ()), ("without effort cap", ("effort",)),
                       ("without scope trim", ("scope",)), ("neither", ("effort", "scope"))):
        s = [savings(i, drop) for i in range(3)]
        rows.append((name, s, [W * (1 - x / 100) for x in s]))
    return rows

def tri(rng, lo, mid, hi):
    # remaining-fraction levers: low-savings end is the larger number
    return rng.triangular(min(lo, hi), max(lo, hi), mid)

def monte_carlo(n=200_000, seed=1, drop=(), conc=20.0):
    rng = random.Random(seed)
    out = []
    for _ in range(n):
        g = {k: (1.0 if k in drop else tri(rng, *v)) for k, v in LEVERS.items()}
        raw = [rng.gammavariate(conc * s, 1.0) for s in SHARES]   # Dirichlet around SHARES
        t = sum(raw); p, m, d, r = (x / t for x in raw)
        b = tri(rng, BUILD[0], BUILD[1], BUILD[2])
        c = (p * g["proof"] + m * g["model"] + d * g["diff"] + r * g["rework"]) * g["agent"] * g["effort"] * g["scope"]
        out.append(100.0 * (1.0 - (c + b / W)))
    out.sort()
    q = lambda f: out[int(f * (len(out) - 1))]
    return dict(median=q(.5), p10=q(.1), p90=q(.9),
                p_gt85=sum(x > 85 for x in out) / n * 100, p_gt75=sum(x > 75 for x in out) / n * 100)

if __name__ == "__main__":
    print("scenario table (savings %, cost $):")
    for name, s, c in scenarios():
        print(f"  {name:20} pess {s[0]:5.1f}% (${c[0]:,.0f})  central {s[1]:5.1f}% (${c[1]:,.0f})  opt {s[2]:5.1f}% (${c[2]:,.0f})")
    print("sensitivity of the central case, one lever moved to its optimistic end:")
    for k in LEVERS:
        lev = dict(LEVERS); lev[k] = (LEVERS[k][2],) * 3
        print(f"  {k:7} -> {savings(1, lev=lev):5.1f}%")
    both = dict(LEVERS); both["agent"] = (0.28,) * 3; both["rework"] = (0.25,) * 3
    print(f"  agent+rework both optimistic -> {savings(1, lev=both):5.1f}%")
    print("Monte Carlo (n=200000, seed 1, triangular levers, Dirichlet shares, conc 20):")
    for name, drop in (("all levers", ()), ("no effort cap", ("effort",)), ("no scope trim", ("scope",)), ("neither", ("effort", "scope"))):
        r = monte_carlo(drop=drop)
        print(f"  {name:14} median {r['median']:5.1f}  p10 {r['p10']:5.1f}  p90 {r['p90']:5.1f}  P(>85%) {r['p_gt85']:5.2f}%  P(>75%) {r['p_gt75']:5.1f}%")
