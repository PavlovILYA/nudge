# LLM contracts v3 implementation plan

**Goal:** Improve model structure/extraction using source-aware generation, then measure v2→v3 on frozen common smoke, independently sealed held-out, and full 51-case native regression.

**Architecture:** Keep Foundation-only contracts and existing strict resolvers. Add bounded source cue/candidate extraction for generation grammar; never compute final task JSON in the grammar. Typed model still supplies values and schedule semantics; Spans model still supplies action/role assignments, verified by real grounding. Old v2 sources reproduce at git 2e0c0de in separate worktree, avoiding duplicated Swift.

**Constraints:** Same production Flat/app/version/model/runtime/inference limits; no cloud, fallback, merge or new PR. All Reports existing at starting HEAD and original51 oracles are immutable. Serialized CPU inference only. No prompt tuning after first v3 native output; subsequent semantic changes require v4.

- [x] 1. Read raw v1/v2 errors; freeze hypotheses and source generation rules. Add failing grammar/grounding tests before implementation. Prompt examples cover broad structural families only.
- [x] 2. Implement typed-v3 and spans-v3 prompt/GBNF. Retain strict enum decoding and final ReminderDraft, fix resolver/grounding only with deterministic reproductions. Check Unicode/UTF16, ё/е, whitespace, overlaps, interrupted action, duplicate occurrences and speech clocks.
- [x] 3. Preserve exact request artifacts (prompt+dynamic grammar+user), sourceCommit and source hashes, grammar/preparation size/time, inference config and audited CPU adapter hash. Dataset/fixture overrides for new held-out without altering shared51.
- [x] 4. Independent sealed held-out: 8 valid +8 rejection cases and independently fixed oracles, outside prompt development. Freeze before any generation; never tune to its first output.
- [x] 5. Strict opt-in historical comparison: transitions/deltas and append-only experiment indexes. Expected contract/build provenance differences explicit; model/runtime/domain/context/oracle mismatches remain refusals.
- [x] 6. Run fixture suites, negative tests, actual grammar parser tests and iOS26 CI check; independently review before first native. Commit clean frozen v3 snapshot.
- [x] 7. Native original8 for Typed/Spans (Flat v2 saved labelled reuse), then held-out16 for all3, then full51 for Typed/Spans. Preserve every attempt and partial JSONL. No concurrent model/build on 8GB Mac.
- [ ] 8. Publish append-only history and per-case attribution/report, update existing PR#8, wait final Actions and leave PR open/unmerged.

## Hypotheses frozen before implementation

- Typed v2's unconstrained `none` and unspoken alarm/calendar branches invite default JSON. Restrict structural alternatives using lexical cues; leave clocks, calendar days, intervals, English weekdays and action extraction to model; always preserve reject for uncertain/conflicting sources. Add eight concise contrastive examples, measure actual tokens.
- Spans v2's arbitrary optional strings invite hallucinated template values. Use nonempty string grammar, omit demonstrably absent roles, and bounded exact-source candidates for temporal/control spans. Unrecognized or multi-condition clauses use nonempty free strings and strict post-generation grounding; do not generate O(n²) substrings or compute action for the model. Add a few examples, no calendar parser expansion before native evidence.
- Prompt/grammar improvements can increase successful generation cost; compare accepted/rejected latency separately. Fixture outcomes validate Swift, not model quality.

## Execution ledger

- Original HEAD verified 2e0c0de; same feature branch/PR8, clean before work.
- Independent sealed heldout16 frozen hash2c4eb4c... before implementer saw phrases. Full data not used to tune prompts.
- Source-aware grammar/strict guard tests RED (missing implementation), then GREEN. Historical v2 cached binary reproduced zero_relative UNEXPECTED_SUCCESS with model minutes1; new guard rejects.
- Independent review found clock regex consuming `на 2027` in action; explicit regression RED then bounded clock numerals GREEN. Unknown time phrase omission RED then required role/guard corrected. No native v3 output seen yet.
- Independent review found over-broad historical source drift, fixed exact allowlist + immutable scorer prefix; Dataset/Core/Flat/unknown evaluator files remain frozen. 34 Python tests pass including incorrect accepted drafts excluded from success latency.
- Actual pinned engine parser: 153 generated grammars accepted, five invalid controls rejected, no GGUF loaded. Fixture original51 all three: 41 PASS+10 SAFE_REJECTION, no other classes.
- Exact old v2 requests reconstructed from isolated pinned2e0c0de worktree; originals untouched, reconstruction labelled no-inference.

- Frozen d5c5165 passed both Actions jobs incl arm64 iOS26. All seven serial native blocks completed:166 attempts/165 runtime calls/163 completed, two Flat timeout partials and one Flat preflight no-call.
- Native smoke Typed2PASS/6WA, Spans6PASS/2FR. Heldout Typed1PASS/7WA/4SAFE/4UNEXPECTED; Spans3PASS/4SAFE/9FR; Flat3PASS/2SAFE/7FR/1WA/3RUNTIME. Full51 Typed11PASS/6SAFE/30WA/4UNEXPECTED; Spans29PASS/8SAFE/14FR. No post-native semantic changes.
- Manual attribution proved Spans grammar candidate boundary defect (разбирать) and Flat compound-preference title corruption; retained in v3, future fixes require a new version. Complete reports/history published separately from all unchanged v1/v2 files.
