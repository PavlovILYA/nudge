# Nudge LLM Lab: Flat / Typed Schedule / Temporal Spans

Experiment v2, 2026-12-03. Base: main dfb74c4 (PR #7 merged). Implementation snapshot: 41d410c. New JSON schemas/prompts are schema-v1; corrected new decoder/resolver versions are typed-v2/spans-v2. Production app remains 0.6.0.6 and Flat; no app/runtime/model/oracle/UI/persistence/Metal edits.

## Evidence and scope

- [Architecture, schemas, source inventory and commands](../CONTRACTS.md).
- [Complete deterministic fixture comparison](contract-comparison-v2-fixture/comparison.md): all 51 fixed oracles for every contract.
- [Real Qwen native smoke comparison](contract-comparison-v2-native-smoke/comparison.md): exactly the same 8 smoke IDs, 24 completed generations, no hidden retries.
- [Machine-readable comparison](contract-comparison-v2-native-smoke/comparison.json) and [all original attempts](contract-comparison-v2-native-smoke/results.jsonl). Each contract subdirectory preserves original JSONL, exact dataset/context snapshot, build hashes and detailed Markdown report. Combined JSONL duplicates evidence for convenient analysis; it does not represent additional inference.
- [Explicitly superseded partial v1](contract-comparison-v1-aborted/README.md): 8 Flat + 2 Typed completed requests, stopped after independent deterministic review, no Spans generation. Source state retained in git commit 0499c34. These attempts are not pooled with v2.

Full **native 51×3 regression was not run**. From the smoke means it would require roughly another 44 minutes of inference alone on this 8-GB Intel Mac, plus verification/loading overhead. These results concern the 8 valid-command smoke cases; no claim is made about native invalid-command rejection rates, the other 43 oracles, or general Russian language accuracy. Fixture correctness is not LLM correctness.

## Quality

| Metric | Flat 0.6.0.6 | Typed v2 | Spans v2 |
|---|---:|---:|---:|
| Fixture PASS / 51 | 41 | 41 | 41 |
| Fixture SAFE_REJECTION / 51 | 10 | 10 | 10 |
| Other fixture classifications | 0 | 0 | 0 |
| Native PASS / 8 | 8 | 0 | 0 |
| Native SAFE_REJECTION | 0 | 0 | 0 |
| Native FALSE_REJECTION | 0 | 8 | 8 |
| Native WRONG_ACCEPTANCE | 0 | 0 | 0 |
| Native UNEXPECTED_SUCCESS | 0 | 0 | 0 |
| Native RUNTIME_FAILURE | 0 | 0 | 0 |
| Syntactically valid native JSON | 8/8 | 8/8 | 8/8 |
| Schema-valid native JSON | 8/8 | 8/8 | 8/8 |

The native smoke has no rejection oracles. Zero wrong acceptances here does **not** establish safety on contradictory or invalid native inputs. Negative deterministic tests separately verify strict schema fields, impossible dates, DST, omission guards, conflicting preferences and hallucinated spans.

### Why results differ

**Flat:** dynamic production GBNF and source evidence constrain the schedule and preferences. Two raw model titles differed from the unchanged exact oracle: `weekly_multiple` generated `Занять спорт`, corrected to `Заниматься спортом`; `tomorrow_alarm_off` generated `Купить хлеба`, preserved from source as `Купить хлеб`. Both carry `action_preserved_from_source_spans`. `speech_spaced_noon` was repaired before inference by the common transcript normalizer. Thus eight final PASS do not mean eight entirely correct raw model outputs.

**Typed:** all eight outputs selected `schedule.type = none`. Seven added unspoken `alarm:false`; Swift rejected these preference conflicts. The alarm-off case had a legitimate false override but omitted tomorrow/10:00 and was rejected by the source condition inventory. Titles also paraphrased or retained temporal clauses in several responses. The first rejection reason masks later independent issues; reports must not pretend only one model error occurred per response. No weekday-name hypothesis could be evaluated: the model never emitted a weekly schedule in these eight requests.

**Spans:** all eight outputs failed grounding. The model repeatedly copied `без будильника` where it was absent, emitted empty repeatText, retained the full command as actionText, or invented a clock from now (`в 2026-12-01T09:00:00Z`). Relative time was also assigned to timeText as the entire command. These are extraction failures; the calendar parser never received a successfully grounded native annotation. They must not be attributed to unsupported Swift temporal grammar.

All eight smoke cases diverge between Flat and the new contracts; the generated comparison lists each case and exact error. Syntax/schema success alone would misleadingly rate all three at 100%.

## Latency, tokens and memory

| Mean unless stated | Flat | Typed | Spans |
|---|---:|---:|---:|
| Runtime total, ms | 22187.407 | 11189.279 | 17956.254 |
| End to end attempt, ms | 22246.974 | 11197.817 | 17966.583 |
| Median runtime, ms | 23618.608 | 11263.007 | 18164.176 |
| p95 runtime, ms, nearest rank | 24889.798 | 15146.695 | 20890.846 |
| Model load, ms | 104.146 | 85.659 | 92.428 |
| Prefill, ms | 13140.475 | 5021.632 | 4820.939 |
| Generation, ms | 8850.279 | 6030.613 | 12996.608 |
| Time to first token, ms | 13408.569 | 5232.194 | 5040.824 |
| Actual system prompt tokens | 758 | 254 | 242 |
| Input tokens | 828.250 | 324.250 | 312.250 |
| Output tokens | 42.750 | 29.625 | 59.625 |
| Swift processing, ms | 27.829 | 2.121 | 3.716 |
| Swift decode, ms | 0.283 | 0.324 | 0.397 |
| New Swift resolver/grounding, ms | combined with normalization/validation | 1.797 | 3.319 |
| New final validation, ms | combined | not reached | not reached |
| Runtime-reported resident MB | 735.125 | 739.375 | 743.625 |

The automatic JSON retains Flat decodeMS separately; its production semantic timer combines normalization, resolution and consistency checking. New final validation is unavailable in native because every new-contract request rejected before reaching it, **not zero**. Fixture processing does reach final validation, with measured timings in the fixture report. Failed attempts often perform less work; their lower Swift/total latency is not a successful-task speed advantage.

Conditions: checksum-pinned Qwen_Qwen3.5-0.8B-Q4_K_M.gguf, revision f36b1ea49a332ede8fe5f389bbf5b3575ef71f48, SHA-256 fb044e93939a70469c905781334f5de1e6c8b608ced6cbc8c9249bd4127d9526; llama.cpp ba16f3f8c9ba560657c211d507039c3856d38d05. Existing production runtime adapter; CPU-only x86_64, 4 threads, greedy, same ChatML/non-thinking, context 2048, input limit 1536, output limit 512, batch/microbatch 64. No prompt exceeded the input budget. No model/API substitutions.

One fresh process per contract block, one cold load followed by seven warm model reuses; sequential Flat → Typed → Spans. No local builds ran alongside measured v2 inference. Compilation and model checksum verification are outside attempt/inference latency. Fixed order, thermal/cache effects, small N and CPU versus iPhone Metal remain limitations. The repeated Flat control from the explicit v1/v2 runs produced byte-identical raw JSON in all 8 cases; its mean runtime changed from 23945.3 to 22187.4 ms, illustrating timing variability rather than a code optimization.

## Model versus Swift attribution

Automatic causal correction/harm counters remain null: final oracle agreement alone cannot establish what the raw model intended. A separate manual inspection of all 24 native raw JSONs supports the following **smoke-only** findings, recorded in `contract-comparison-v2-native-smoke/manual-annotations.json`:

- Flat: 2 exact-oracle title deviations corrected, 0 observed cases where Swift changed a fully correct raw interpretation into an incorrect task. One independent pre-inference transcription repair.
- Typed/Spans: no model error was repaired into a correct final task; every result rejected. No observed fully correct raw output was spoiled by Swift. This is not a general proof that their resolvers cannot introduce errors.
- Spans: 0/8 correctly labelled native requests that Swift could not parse, because 0/8 complete annotations were correct/grounded. Conditional parser failure among correct native annotations is undefined (zero denominator). The automatic grounded-but-unsupported proxy is unavailable for the same reason.
- In canonical fixture annotations, 2/51 requests (3.92%) are correctly assigned to temporal roles but outside the bounded parser: ordinal weekday and alternative clocks. Both safely require clarification. This deterministic coverage result does not repair or excuse native extraction errors.

Normalization note counts (3/1/1) include shared transcription repair; they are not automatically treated as model correction counts. Error categories and stages are persisted for title/date/time/recurrence/weekday/alarm/Calendar, JSON/schema, semantic processing and parameter conflicts. A rejected request has no final field values to compare; omitted fields must not be guessed from its first rejection code.

## Architecture and maintenance cost

Directly reusable Swift files are under `experiments/llm-lab/Sources/Contracts/`:

| File | Lines | Approximate branch tokens* | Role |
|---|---:|---:|---|
| ContractCore.swift | 186 | 27 | Protocol, diagnostics, strict decode, calendar primitives, defaults, source cue inventory |
| TypedScheduleContract.swift | 185 | 65 | Typed associated-value enum, strict decoder, own resolver/prompt/GBNF |
| TemporalSpansContract.swift | 205 | 62 | Decoder, source/overlap/coverage verification, bounded Russian parser, own resolver/prompt/GBNF |
| FlatContract.swift | 23 | 4 | Adapter around the unchanged production implementation |

*Lexical counts of if/guard/case/catch/for/while, including pattern cases; not cyclomatic complexity. Total 599 lines including shared code. Existing LLMReminderIntent.swift is 737 lines but includes diagnostics/runtime metric types as well as Flat semantics; comparing all 737 directly against the two small new files would be misleading. RuleBasedInterpreter is in the existing 261-line domain/context file.

Typed shifts the model's burden to selecting a discriminated branch and filling a few typed values; Swift owns date/default calculations. Maintaining enum/schema/GBNF consistency is its main cost. Spans needs source location/overlap checks plus Russian morphological vocabulary and full-span consumption; adding a supported phrase requires deterministic parser/guard tests. Its language surface has a higher expected maintenance cost even though this deliberately bounded implementation is only 20 lines longer than Typed. Shared cue guards are conservative and do not compute schedules or route through Flat.

Common production mechanisms remain InterpretationContext/ReminderDraft, RecurrenceRule, TaskDateRules wall time/defaults/validation, and contract-independent transcript cleanup. No new JSON is converted to Flat and no fallback exists. Foundation weekday numbering remains Sunday=1 through Saturday=7. Future iOS integration includes ready Swift sources and selects the interpreter around the existing runtime; no rewrite into iOS-specific services is needed. The implementations save nothing.

Independent review found v1 omission guards and duplicate-key validation insufficient. Explicit v2 safety tests first reproduced the defects, then passed. Infrastructure tests also guard source evidence from overwrite, reject incomparable runtime/sampler/prompt/context data, and correctly count Flat decoder-stage failures. A later harness-only diagnostic patch distinguishes malformed/schema JSON from runtime failures; it changes no contract source, prompt, grammar, accepted draft, or any of the 24 saved valid-JSON native outcomes.

## Recommendation and limits

Keep Flat as the app's working contract. In this measured smoke it produced usable tasks while the new prompts did not, but eight valid commands do not settle architectural superiority or invalid-command safety.

If choosing the next experiment, investigate Typed first: its independently tested Swift enum/resolver is smaller in language scope, and the observed immediate failure is model branch/default preference selection. A separately versioned prompt/GBNF experiment can test explicit branch examples and grammar constraints on unspoken preferences, followed by held-out cases and the full common oracle. Do not silently tune this measured v2 or deploy it.

Spans should next test whether this exact small model can faithfully extract complete source-grounded roles at all; adding more Russian parser rules cannot fix fabricated spans. Its parser already passes supported canonical fixtures, but the current native run provides no successful end-to-end signal. Both alternatives are ready as reusable Swift experiment implementations, with bounded vocabulary/conservative clarification behavior; neither is recommended for shipping on this evidence.

## Verification and PR

Local: all production/control self-tests, new strict decoder/resolver/negative checks, source omission/DST checks, 9 offline comparison checks, full three-contract fixture comparison and concurrent-build check passed. All original 51 oracles and production source hashes remain unchanged.

GitHub Actions run [47109821798](https://github.com/PavlovILYA/nudge/actions/runs/47109821798) passed the exact arm64 iOS 26 source typecheck, mandatory Flat/new fixture checks and unsigned Device build; Simulator app build also passed, with reminder unit tests still running at report creation. Final HEAD validation status is reported in the PR and handoff rather than inferred from these intermediate results.

[PR #8](https://github.com/PavlovILYA/nudge/pull/8), feature branch `feat/llm-contract-comparison`, base `main`. No merge performed.
