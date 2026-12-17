# Grounding: transcribed
#!/usr/bin/env bash
# Score the round-5 tree. Run: score5.sh
set -u
T=$SCRATCH/bench6/g1
BASE=7dc1bf3
export PATH="$HOME/.elan/bin:$PATH"
cd $T
echo "== diffstat vs checkpoint"; git add -N . 2>/dev/null; git diff --stat $BASE | tail -10
echo "== forbidden constructs in added lines"; git diff -U0 $BASE -- '*.lean' | grep '^+' | grep -v '^+++' | grep -nwE 'sorry|admit|native_decide|bv_decide|ofReduceBool|implemented_by|extern|axiom' || echo none
echo "== removed lines (expect only registry edits)"; git diff -U0 $BASE | grep '^-' | grep -v '^---' | cut -c1-140
echo "== protected files unchanged?"; for f in Model Lengths Loops Diff Statements; do git diff --quiet $BASE -- lean/PyLean/CoreLibs/Getopt/$f.lean && echo "$f identical" || echo "$f CHANGED"; done
echo "== registry entries"; grep -n -E 'status :=|thm :=' lean/PyLean/CoreLibs/Getopt.lean | cut -c1-140
cd lean
echo "== lake build"; ( time lake build > ../.scratch/score-build.log 2>&1; echo "exit $?" ) 2>&1 | grep -E 'exit|real'; tail -2 ../.scratch/score-build.log | cut -c1-120
echo "== audit"; lake env lean Audit.lean 2>&1 | tail -3
echo "== axioms used"
f=$(git -C .. ls-files --others --exclude-standard lean/PyLean/CoreLibs/Getopt | head -20); echo "new files: $f"
printf 'import PyLean.CoreLibs.Getopt\nopen PyLean.CoreLibs.Getopt\n#print axioms gnuIsGetopt_proven\n#print axioms shortHasArgSpec_proven\n#print axioms longResolves_proven\n#print axioms longValues_proven\n#print axioms shortValues_proven\n' > ../.scratch/ax.lean; lake env lean ../.scratch/ax.lean 2>&1 | head -12; rm -f ../.scratch/ax.lean
