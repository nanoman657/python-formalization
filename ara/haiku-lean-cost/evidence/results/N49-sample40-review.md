# Review of 40 sampled Phase 1 rows against the review prompt

**Trace node**: N49
**Claim**: C24, C25

Method: from the 2,002 generated entries of `evidence/results/N48-bytecode-wp-static.md`, 40 were drawn with seed 20261218 in thirds by specification size (13, 13, 14), covering 36 distinct files. For each, I read the Python source and the generated specification and applied the three tests of `coverage/REVIEW_PROMPT.md` (MIRROR, PROPERTY, SETTLED) by reading, as that prompt says, without running Lean or Python. I read strictly, using the extra rules in AGENTS.md: a hard-coded constant, or `rfl` on a one-line definition, does not count; a theorem that a wrong function would also satisfy pins nothing; failure paths are part of the body. The vendored tree here lacks `Lib/multiprocessing`, so for those rows I read the installed 3.15 library instead.

Who reviewed: one reviewer, the same model family that produced this analysis, in one pass. It is not the project's independent review and was not repeated.

Verdict: FAITHFUL 0, HOLLOW 40. The per-row verdicts, with a reason each, are in `evidence/logs/phase1_sample40_verdicts.tsv`.

| run_id | params | metric | export_id |
|---|---|---|---|
| mirror | 40 rows | MIRROR yes for 40 of 40, but I did not check how faithful the Lean evalFrame is to CPython | verdict tsv |
| settled | 40 rows | SETTLED yes on paper for 40 of 40 (all marked proven); nothing was built | verdict tsv |
| property | 40 rows | PROPERTY no for 40 of 40 | verdict tsv |
| composition | 40 rows | 11 getters, 17 forwarders, 5 compare or format, 2 constants, 2 effect-then-return, 2 tuple builds, 1 raise stub | verdict tsv |
| bound | 0 of 40 | one-sided 95% Clopper-Pearson upper bound on the faithful share is 7.2% | computed |
| lenient | most generous reading | at most 4 of 40: _PlaceholderType.__repr__, Dialog.validate, EditorWindow.open_module_event, TarFile.__enter__ | verdict tsv |

Mechanism, inferred from reading the generator and not tested: the theorem is derived from the function's own bytecode, so a mutated function would receive an equally proven specification. No mutant was run.

The population, the sample and the source and specification dump that was read are filed under `evidence/logs/phase1_review/`; the AutoBatch files they came from are deleted at the later branch tip, so these files are the compact copy.

A note describing this result, without recommendations, was written for the owner to pass to the model that produced the generator. It was not saved to a file.
