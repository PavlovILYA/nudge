# LLM contract comparison implementation plan

**Goal:** Compare final production ReminderDraft values for Flat, Typed Schedule and Temporal Spans using the unchanged 51-case oracle.

**Architecture:** Foundation-only Swift files under experiments/llm-lab/Sources/Contracts compile alongside production domain files. Flat delegates exclusively to unchanged LocalLLMInterpreter. Typed decodes a discriminated enum; Spans validates source spans and parses bounded Russian constructions. Shared code handles calendar primitives, defaults and final validation only.

**Tech stack:** Swift 6, Foundation, existing llama.cpp adapter; Python standard library for offline report aggregation.

**Spec:** User's 20-part task in this session. No app, runtime, oracle or Flat prompt changes; no merge.

## Tasks

- [x] 1. Add decoder/resolver safety tests, observe missing implementation; implement independent contracts and shared calendar primitives. Check source spans, unknown/null/incompatible fields, impossible dates, DST, source omissions, literal numbers and settings conflicts.
- [x] 2. Add contract selection, per-contract fixtures, stage diagnostics, saved-result comparison. Preserve old CLI and all Flat tests. Verify complete fixture suites and negative checks.
- [x] 3. Add explicit iOS SDK typecheck CI using production domain source and platform adapters; keep implementations outside shipping target. Pin control source hashes.
- [x] 4. Freeze contract version and execute sequential real native smoke (8 cases each), preserving raw JSON, partial results and runtime metrics. Full regression if resources permit; no tuning after measurement.
- [ ] 5. Generate comparison and architectural report, review diff, commit/push focused feature branch, create PR, inspect Actions. Do not merge.

## Review focus

- An action containing numerals must stay an action, never an inferred date.
- Missing spans and overlapping/hallucinated spans must reject instead of dropping user intent.
- Unknown schema fields and explicit null preferences must not silently disappear.
- Day-only recurrence, elapsed intervals and DST must preserve production domain semantics.
- Unavailable metrics and unexecuted native attempts must remain explicit rather than becoming zero/success.

## Review and execution ledger

- V1 self-tests and all three deterministic 51-case fixture suites passed.
- Independent review reproduced missing noon/midnight/word-clock/weekday cue guards, duplicate-key acceptance, incorrect Flat schema-rate attribution, unsafe saved-output overwrite and insufficient provenance checking.
- V1 native stopped deliberately after 8 Flat + 2 Typed completed attempts. Original JSONL and build/context snapshots are retained in Reports/contract-comparison-v1-aborted; source state is commit 0499c34. No v1 Spans native attempts, no complete v1 three-way quality conclusion.
- Review omission tests observed RED (midnight silently accepted), then GREEN after explicitly versioning typed-v2/spans-v2. Duplicate root/nested/escaped-equivalent keys are rejected before Foundation decoding.
- Offline comparison tests observed four RED failures for stage counting, overwrite, sampler and provenance; all nine now GREEN.
- Concurrent CLI build regression verified: two starts both pass; exactly one compiler invocation under flock.
- New schemas/prompts remain v1; resolver/decoder v2 is a safety correction, not native-output-driven tuning. Control source hashes/oracles/inference settings unchanged.
- Native v2 smoke must use the final frozen source snapshot; no local compilations alongside inference.

- Native v2 complete: 24/24 real calls, Flat 8 PASS, Typed 8 FALSE_REJECTION, Spans 8 FALSE_REJECTION; no runtime failure. No native full regression claimed.
- Contract sources checked byte-identical to measured build manifests after inference. Shared model/config/context unchanged. Original JSON and manual role/correction annotations retained.
- Offline report regenerated from saved JSONL without GGUF; decode means correctly include Flat production diagnostics. Invalid new-contract JSON initially reproduced RUNTIME_FAILURE in full CLI, now correctly yields FALSE_REJECTION/json_invalid via harness-only attribution; contract sources unchanged.
- GitHub Actions run 47109821798 confirms exact arm64 iOS26 compilation and required fixtures; both Release app builds passed. Final HEAD pipeline still needs completion after report commit.
