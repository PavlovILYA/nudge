# LLM contract comparison implementation plan

**Goal:** Compare final production ReminderDraft values for Flat, Typed Schedule and Temporal Spans using the unchanged 51-case oracle.

**Architecture:** Foundation-only Swift files under experiments/llm-lab/Sources/Contracts compile alongside production domain files. Flat delegates exclusively to unchanged LocalLLMInterpreter. Typed decodes a discriminated enum; Spans validates source spans and parses bounded Russian constructions. Shared code handles calendar primitives, defaults and final validation only.

**Tech stack:** Swift 6, Foundation, existing llama.cpp adapter; Python standard library for offline report aggregation.

**Spec:** User's 20-part task in this session. No app, runtime, oracle or Flat prompt changes; no merge.

## Tasks

- [ ] 1. Add decoder/resolver safety tests, observe missing implementation; implement independent contracts and shared calendar primitives. Check source spans, unknown/null/incompatible fields, impossible dates, DST, source omissions, literal numbers and settings conflicts.
- [ ] 2. Add contract selection, per-contract fixtures, stage diagnostics, saved-result comparison. Preserve old CLI and all Flat tests. Verify complete fixture suites and negative checks.
- [ ] 3. Add explicit iOS SDK typecheck CI using production domain source and platform adapters; keep implementations outside shipping target. Pin control source hashes.
- [ ] 4. Freeze contract version and execute sequential real native smoke (8 cases each), preserving raw JSON, partial results and runtime metrics. Full regression if resources permit; no tuning after measurement.
- [ ] 5. Generate comparison and architectural report, review diff, commit/push focused feature branch, create PR, inspect Actions. Do not merge.

## Review focus

- An action containing numerals must stay an action, never an inferred date.
- Missing spans and overlapping/hallucinated spans must reject instead of dropping user intent.
- Unknown schema fields and explicit null preferences must not silently disappear.
- Day-only recurrence, elapsed intervals and DST must preserve production domain semantics.
- Unavailable metrics and unexecuted native attempts must remain explicit rather than becoming zero/success.
