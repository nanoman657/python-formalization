# Base-context size of the harness (local probe)

**Trace node**: N21
**Claim**: C04

Method: `claude -p` on CLI 2.1.351 with model Haiku, prompt "Reply with just: ok", `< /dev/null`, JSON output parsed from the first `{` (a "no stdin data received in 3s" warning precedes it otherwise). Base context = cache read + cache write + uncached input of the single request. Flags for the minimal harness: `--system-prompt "<short>" --tools "<list>" --setting-sources "" --strict-mcp-config --disable-slash-commands`. Prompt first, then flags: with the prompt after `--tools` it is swallowed as a tool value.

| run_id | params | metric | export_id |
|---|---|---|---|
| default | default harness in this environment | 25,123 tokens (cache read 13,939 + cache write 11,182) | `evidence/logs/bench_notes.md:146` |
| min1 | minimal harness, tools = Bash | 2,930 tokens | same |
| min4 | minimal harness, tools = Bash, Edit, Read, Write | 4,257 tokens | same |
| bench | the benchmark subagents (from transcripts) | 63k tokens (45.5k system prefix + 17k prompt) | same |
| bare | `--bare` with `--tools` | two attempts failed with a prompt-parsing error; not retried; `--bare` untested | none |

Not measured: whether the cloud harness allows a prefix this small, and the effect of the smaller prefix on proof quality. `scripts/bench/README.md` idea 4 estimated the 64k fixed prefix at roughly 13% of cost; that figure was an estimate, not read from usage.
