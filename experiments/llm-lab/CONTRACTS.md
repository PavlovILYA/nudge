# Current experiment: Typed/Spans v3

See [the frozen v3 protocol](Reports/contract-comparison-v3/protocol.md). `--contract typed` / `spans` now selects v3. JSON schema and the production core remain stable; source-aware generation and contrastive examples are versioned separately. Exact request artifacts, source hashes and git SHA are retained per attempt. The v2 implementation remains reproducible at git `2e0c0de` in an isolated worktree; all old reports are immutable.

```bash
./lab grammar-check --mode native  # actual pinned parser, no GGUF
python3 -m unittest discover -s . -p 'test_*.py'
python3 run-v3.py --output Reports/contract-comparison-v3
./lab compare --history --saved OLD/results.jsonl --saved NEW/results.jsonl --output FRESH
python3 history.py --saved RUN/results.jsonl --output Reports --experiment-id ID --git-sha SHA --hypothesis TEXT --conclusion TEXT --suite SUITE
```

`--history` explicitly permits audited version/helper changes while keeping scorer, dataset, domain/runtime, binary, CPU adapter, inference settings and fixed contexts comparable. It lists all source drift; a changed per-case oracle/context is NOT_COMPARABLE. The default comparison remains strict. History entries are immutable; history.json/history.md are derived indexes. Counts distinguish runtime invocation, token-producing generation, and completion; default diagnostics do not prove inference. Performance is split into correct tasks (PASS), all accepted drafts, and rejected attempts.

## v2 architecture reference

# Three-contract experiment v2

This experiment uses the unchanged 51-case `Datasets/regression.json` oracle. A synthetic fixture is a test of Swift, **not evidence of LLM quality**. The baseline, model, runtime, inference settings and app version are unchanged.

## Source inventory and integration

| Responsibility | Existing source | Experiment use |
|---|---|---|
| Domain/context/draft | `Nudge/ReminderInterpreter.swift` | Same real InterpretationContext and ReminderDraft; contract-independent transcript spacing repair and command cleanup |
| Recurrence | `Nudge/RecurrenceRule.swift` | Same Foundation numbering (Sunday 1, Friday 6), recurrence validation and occurrence computation |
| Date/default rules | `Nudge/TaskDateRules.swift` | Same strict wall-clock/DST checks, date precision, alarm/Calendar defaults and final validation |
| Flat-specific | `Nudge/LLMReminderIntent.swift` | Unchanged decoder, source evidence, normalization, dynamic grammar, prompt and LocalLLMInterpreter |
| Runtime | `Nudge/LlamaRuntime.swift`, Lab `Inference.swift`, `build.py`, `runtime.lock.json` | Same production runtime, existing audited macOS CPU adapter and checksum pins |
| Harness | Lab `Dataset.swift`, `Comparison.swift`, `Report.swift`, `Tests` | Fixed contexts, exact final draft comparison, classification and saved evidence |

`control.lock.json` pins the control code, prompt version, oracle, smoke selection and runtime lock. Changing one requires explicitly versioning a new experiment; build refuses silent control drift. This does not pin the shipping application to old code: the lock applies only to this experiment.

Portable Swift files to reuse on iPhone, directly:

- `Sources/Contracts/ContractCore.swift`: small `LLMContract` boundary, strict decoding helpers, typed clock, calendar primitives, preference/default handling, diagnostic trace.
- `Sources/Contracts/TypedScheduleContract.swift`: `ScheduleIntent` associated-value enum, strict `TypedScheduleIntent` decoder, `TypedScheduleContract` resolver, prompt and grammar.
- `Sources/Contracts/TemporalSpansContract.swift`: strict `TemporalSpansIntent` decoder, source grounding, `RussianTemporalParser`, independent `TemporalSpansContract` resolver, prompt and grammar.
- `Sources/Contracts/FlatContract.swift`: control adapter and selection helper; no Flat algorithm copy.

These compile with the existing production domain sources. They import **Foundation only**, implement no persistence, and are outside the Xcode project/synchronized Nudge directory. They are never packaged in the shipping IPA. Future integration consists of including the selected Swift files and domain types, supplying `InterpretationContext`, then choosing the contract around the existing runtime call. `check-ios.py` compiles the **exact files** for arm64 iOS 26 with `swiftc -typecheck`, using the audited platform-only adapters. No fake ReminderDraft or RecurrenceRule is used. Locally a CLT-only installation cannot perform the iOS SDK check; the required Actions step supplies Xcode.

## Versions and review

The JSON schemas and compact prompts remain schema-v1. Resolver/decoder versions are **typed-v2** and **spans-v2** after independent review found missing cue guards and duplicate JSON-key acceptance. The initial incomplete native v1 attempt is preserved under `Reports/contract-comparison-v1-aborted/`; it is not pooled into v2 metrics. V2 rejects duplicate keys, including escaped-equivalent names, at every object depth before decoding. The shared lexical cue inventory computes no dates and does not normalize Flat fields. Each resolver remains independent. Unsupported explicit cues such as later/evening/next week require clarification rather than silently becoming an undated task.

## Contracts

Flat keeps the production format, including accepted legacy responses:

```json
{"title":"Поливать цветы","hour":20,"repeatUnit":"weekdays","interval":1,"weekdays":[6]}
```

Typed classifies the schedule in the model:

```json
{"title":"Поливать цветы","schedule":{"type":"weekly","days":["friday"],"time":"20:00"}}
```

Spans extracts text; Swift classifies and computes:

```json
{"actionText":"поливать цветы","timeText":"в 20:00","repeatText":"Каждую пятницу"}
```

### Typed schema v1

Every root requires `title` and `schedule`; optional `alarm` / `calendar` are explicit booleans. Missing means unspecified, never false; explicit null is rejected. Unknown fields are rejected at every object boundary.

| schedule.type | Required fields | Optional fields |
|---|---|---|
| none | type only | none |
| once | at least day or time | other of day/time |
| after | minutes, 1...525600 | none |
| weekly | days, nonempty unique English weekday array | time, start |
| interval | unit, every (positive production-bounded integer) | time, start only for days/weeks/months |
| monthly | day (1...31), every (1...365) | time, start |
| reject | reason: ambiguous / unsupported / conflict | none |

`time` is exactly `HH:mm`. `day`/`start` accept today/tomorrow/day_after_tomorrow, an English weekday, MM-DD or YYYY-MM-DD. The decoder additionally supports explicit `offset:N` for bounded offsets (-3650...3650); the v1 generation grammar intentionally emits only the smaller day vocabulary. Month days are checked against the real year/calendar; February 30 and strict DST gaps/folds reject. Elapsed intervals cannot carry a clock or calendar start. Monthly recurrence requires recurrence words in source. Swift source inventory guards missing/invented condition classes and contradictory source conditions, but does not replace model calendar values with Flat parsing. Thus wrong weekday/date classifications remain measurable model errors.

### Spans schema v1

Required `actionText`; optional dateText/timeText/repeatText/preferenceText are non-null strings. Temporal/control spans must occur **uniquely as whole-word substrings of the normalized source**, allowing case and ё/е folding. They cannot overlap. After removing them, command-prefix cleanup and whitespace joining must exactly reproduce actionText. This permits `Купить завтра молока` → actionText `Купить молока` without accepting invented or paraphrased actions. A temporal cue left in action rejects. No standalone numeral is searched for as a date.

Supported expressions are deliberately bounded: today/tomorrow/day after tomorrow; numeric Russian named-month dates with optional year; one-off weekdays; `через N минут/часов`, `через час`; clocks with digits, bounded Russian numbers and morning/evening/day/night qualifiers, noon/midnight; all selected weekdays, daily/weekly/monthly, every N minutes/hours/days/weeks/months; numeric monthly day and `пятого числа каждого месяца`. Preference clauses must be consumed completely. Arbitrary ordinal monthly days, ordinal weekdays, ranges, exceptions and unsupported colloquialisms require clarification. Conflicting conditions reject. There is no Flat fallback.

Spans grounding is **not proof that the model assigned the right role**. Diagnostics distinguish schema, grounding, resolver, and final-validation failures. `groundedButUnsupportedRate` measures source-grounded extractions the bounded Swift parser could not consume; manually inspecting the saved JSON is necessary to distinguish a correctly labelled unsupported expression from a model assigning the wrong role. Unsupported does not silently become an undated task.

## Run and compare

```bash
cd experiments/llm-lab
./lab self-test
python3 test_compare.py
./lab test --mode fixture                    # backwards-compatible Flat
./lab test --mode fixture --contract typed
./lab test --mode fixture --contract spans
python3 check-ios.py                         # Xcode with iOS SDK required
./lab test --mode native --suite smoke --contract typed
./lab compare --mode native --suite smoke
./lab compare --mode native --suite regression
./lab compare --saved /path/flat/results.jsonl \
  --saved /path/typed/results.jsonl --saved /path/spans/results.jsonl \
  --output /path/offline-comparison
```

`test` keeps exit 0 for all correct, 1 for quality failures, 2 for setup failure. `compare` continues on individual quality failures, generates the comparison, and exits 0 when aggregation succeeds; setup/comparability failures exit 2. Compare exit 0 never implies good model quality. Fixture overlays remain fixture-only. Existing fixtures and independent new JSON fixtures go through each actual decoder/resolver; no new-format JSON is converted to Flat. Use explicit `--output` directories to keep runs separated. Saved comparisons require the adjacent original `dataset.json`, refuse duplicate attempts and differing contexts/oracles/model/runtime/mode, and can represent partial case sets explicitly. Existing comparison outputs are never overwritten. Shared runtime/domain/config source hashes, compiler/CPU architecture, sampler and prompt versions within each contract must agree.

Each test run flushes original raw output and processing result after every attempt. Timestamp/UUID directories preserve repeats independently. Comparison writes `comparison.md`, `comparison.json` (summaries, divergences, provenance) and a combined `results.jsonl`. It lists cases where either classification **or actual draft** differs. Run-level reports retain each full JSON and final field difference.

Native comparison uses fresh serial process blocks in fixed Flat/Typed/Spans order; every block has one cold load and warm sequential reuse thereafter. Runtime metrics retain coldStart, loading, prefill, generation, first-token latency, actual tokenizer counts, RSS/footprint samples. Compilation and model checksum verification occur before attempt timing. There are no hidden retries. Order/thermal/cache effects remain a limitation: repetitions with rotated order would be a separate saved experiment. These Intel CPU measurements do not predict iPhone Metal latency.

Swift decode/resolution/validation timings are separate for the new contracts; Flat's unchanged production diagnostic combines normalization, semantic resolution and consistency validation. The extra harness final-validation check is included in wallMS. Flat split resolver/final-validation times remain unavailable. Correction/harm causal counts are unavailable without an independent annotation of what the raw model output meant before Swift; final PASS alone cannot prove a correction. Normalization notes are counted separately and do not claim model errors were fixed. Missing metrics are null/unavailable, never zero.

## Mandatory checks versus research results

Actions retains the required unchanged Flat self-tests/smoke/full fixtures. New decoder, grounding, omission, conflict, date/DST and final-draft fixture checks plus iOS typechecking are mandatory. Offline report tests verify comparison safety. These checks test deterministic software correctness; they do not demand perfect LLM accuracy. Native generation is explicit/manual and never downloads GGUF in PR CI. Research failures remain in reports and do not modify the oracle or shipping interpreter.

## Frozen v3 results

See [complete v3 experiment](Reports/contract-comparison-v3/comparison.md) and [version history](Reports/history.md). Typed-v3/spans-v3 were frozen at d5c5165 before native. Known grammar-preparation and unsafe-value defects are retained for measurement; fixes require v4. Grounding stages alone do not assign causal blame: inspect saved Requests and manual annotations. Model failures may unload weights; cold/warm counts in actual metrics supersede the usual one-cold-block assumption.

## Active optimization (iteration 1/3)

`--contract flat` remains the frozen production baseline. `--contract flat-opt` uses its original decoder/normalization/calendar path through a small experimental adapter, with a shorter prompt and source-bound title/clock grammar. Typed-v4 and spans-v4 omit regenerated action text; a shared bounded source-action extractor preserves it. Legacy fixture title/action annotations remain readable; Spans still verifies supplied legacy actions. Experimental source-fact validation and Typed value checks reject impossible/past/DST/conflicting/ordinal requests and mismatched values, without modifying shipping sources. Source-aware constraints now deliberately bind supported temporal values as an optimization; these versions are not the old unconstrained model-only experiment.

[Optimization subset and verification](Datasets/optimization-1/README.md). Run30 serial real attempts using the existing runner: `python3 run-v3.py --stage optimization --output /fresh/iteration-directory`. Use macOS `launchctl submit` with `caffeinate -i` for independent execution. `runner-state.json` retains PID/iteration/timestamps/final exit; `protocol-progress.json`, contract logs and flushed Lab JSONL retain progress/evidence. No automatic retries or next iteration. Inspect saved results only when requested; after at most three optimization iterations assess progress before continuing. Full native51 for the original Flat is still unavailable.

## Optimization iteration 2/3

[Actual iteration1 results and field-level causes](Reports/optimization-1/summary.md), [targeted iteration2 subset](Datasets/optimization-2/README.md). Active IDs:flat-opt-v2,typed-v5,spans-v5. Flat no longer permits gratuitous issues or competing calendar representations on supported source; spoken preferences are required. Typed restricts known-invalid sources to reject rather than repaired fields. Spans preserves successful extraction with a shorter prompt. Shared source-action cleanup preserves final named letters. The original Flat baseline and published research remain unchanged. Native first subset was30 actual attempts, not full51 baseline regression.

For independent one-shot execution use a macOS launchd plist (RunAtLoad=true,KeepAlive=false), then `launchctl bootstrap gui/<uid> /absolute/job.plist`. `launchctl submit` automatically keeps a failed job alive and must not be used for quality-failure exit1. Runner now refuses an existing state before writing. `--iteration 2` chooses the second ten-case catalog; no automatic iteration loop.

## Optimization iteration 3/3

[Second-run raw results and matched comparison](Reports/optimization-2/summary.md), [third-run target](Datasets/optimization-3/README.md). Second run30/30 complete:Flat6PASS/3SAFE/1FR,Typed7PASS/3SAFE,Spans7PASS/3SAFE. Raw Flat weekly interval2 was corrected by Swift; monthly interval2 caused the remaining refusal. Only Flat changes to flat-opt-v3:source-bound numeric recurrence/elapsed amounts. Its system prompt stays flat-opt-v2, and Typed-v5/Spans-v5 sources/prompts stay unchanged. All30 third-run results will be newly generated; no old-version result substitution. Ten shared target cases, eight extending current Typed/Spans coverage. No fourth iteration or full regression started automatically.

## Post-optimization evaluation and full regression

[Third actual raw results and three-iteration matched comparison](Reports/optimization-3/summary.md):30 attempt records,28 completed,2 partial Spans runtime timeouts; no unsafe acceptances. Flat8PASS/2SAFE;Typed6PASS/2SAFE/2FR;Spans6PASS/2SAFE/2RUNTIME. Remaining Typed failures traced to calendar days/weeks permitted by a clockless elapsed grammar branch, now narrowly fixed as typed-v6 (system prompt remains typed-v5). Flat-opt-v3 and Spans-v5 are unchanged. Spans timeout cause remains unresolved; no timeout/runtime/model or architecture change is justified by saved metrics alone.

[Full matched corpus67](Datasets/full-regression-67/README.md),[separate extras2](Datasets/optimization-extras/README.md):`python3 run-v3.py --stage full-regression --output /fresh/path` starts201 actual matched calls plus6 separate extra calls, serially. First background gate checks/builds pinned GBNF parser without GGUF; failed gate stops before model calls. Each actual generation uses current sources, fixed model/settings, exact context/oracles and original JSONL capture, no retries or cached answers. One-shot launchd KeepAlive=false,LaunchOnlyOnce=true; no CI polling or fourth optimization iteration.

[New independent20](Datasets/heldout-next-20/README.md) sealed as12valid/8reject with SHA256. No native or fixture run; not included in the full runner or optimization. Review full results before requesting this independent evaluation. Production Flat/full51 remains separately unmeasured; optimized full67 is not substituted as its score.
