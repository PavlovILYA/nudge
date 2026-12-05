# Nudge LLM Lab — three-contract comparison

See [CONTRACTS.md](CONTRACTS.md) for the Flat / Typed Schedule / Temporal Spans architecture, schemas, iOS compilation check and comparison commands. Flat 0.6.0.6 remains the frozen control. The original setup and control details follow.

A terminal-only integration lab for **Intel macOS 15+ / Swift 6.1+**, Python 3 (standard library), and CommandLineTools or Xcode. No SwiftUI, AlarmKit, SwiftData store, Simulator, server or additional inference runtime. App version stays 0.6.0.6. This directory is not an Xcode target and is never packaged in the IPA.

## Run

From the repository:

```bash
cd experiments/llm-lab
./lab self-test
./lab test --mode fixture
./lab test --mode fixture --suite smoke
./lab test --mode fixture --fixtures Fixtures/reported.json
```

Fixture mode **does not load or download GGUF or llama.framework**. First compilation takes roughly a minute on the development Intel Mac; subsequent unchanged runs use a content/toolchain-keyed binary under ignored `build/llm-lab/fixture`. Fixture execution itself takes seconds. `Fixtures/flat.json` contains synthetic canonical responses plus explicitly labelled historical errors that current Swift can safely normalize. `Fixtures/reported.json` overlays original bad model responses on the **same unchanged valid-command oracles**. These are expected to produce FALSE_REJECTION; they are not relabelled safe just because a validator notices a missing hour. This second command deliberately exits 1. Its rejection/raw-JSON behavior is asserted by `self-test`.

The original baseline found a production WRONG_ACCEPTANCE in `explicit_calendar_on`. Production source-action extraction now excludes clear trailing Calendar/alarm control clauses, preserving quoted text and literal task words. The unchanged 51-case fixture suite passes with **41 PASS + 10 SAFE_REJECTION**, exit 0. See Reports/README.md for both the original baseline and the subsequent fix report. The oracle was never changed to include “добавь в календарь”.

### Native setup (explicit, once)

```bash
# Downloads only the pinned ~75 MB official framework archive, checks SHA-256,
# and extracts it into ignored build/llm-lab/vendor. Never downloads weights.
./prepare-runtime.sh

# Or reuse a locally downloaded, checksum-verified official archive:
./prepare-runtime.sh --archive /path/to/llama-b12894-xcframework.zip
```

The model is never auto-downloaded. Default model path is the existing repository cache `build/llm-research/Qwen_Qwen3.5-0.8B-Q4_K_M.gguf`. A missing/corrupt model stops with exit 2. To explicitly download when necessary (approximately 580 MB), use the immutable model URL from `runtime.lock.json`, download to a temporary file, verify its full SHA-256, then rename it into your chosen cache. Keep weights outside Git. The program streams a SHA-256 verification before **every native invocation** and refuses other model files, even if they have the expected filename.

```bash
./lab test --mode native --suite smoke
./lab test --mode native --suite regression
./lab test --mode native --case weekly_sunday_noon
./lab test --mode native --suite smoke \
  --model /absolute/path/Qwen_Qwen3.5-0.8B-Q4_K_M.gguf \
  --output /absolute/path/to/local-reports
```

An existing verified macOS framework slice can be reused with `LLAMA_FRAMEWORK_SLICE=/absolute/path/llama.xcframework/macos-arm64_x86_64`. Its universal native binary must match the pinned official release binary SHA. A different/rebuilt binary is refused rather than silently labelled the pinned runtime. Framework symlinks are preserved during extraction. Neither fixture mode nor CI needs this setup.

Commands run serially; no concurrent inference, automatic retry or fallback is used. Do not run native suites alongside another model or a large build on the 8-GB development Mac. The production per-request **60-second deadline** is preserved: resource contention can produce RUNTIME_FAILURE, which remains in its run report. CPU speed is not an iPhone Metal benchmark.

### Options and exit codes

- `--suite regression` (default): every fixed oracle in Datasets/regression.json; `smoke`: the ordered IDs in Datasets/smoke.json.
- `--case ID`: select one case from the chosen suite.
- `--fixtures FILE`: fixture-only JSON overlay, never permitted in native mode.
- `--dataset FILE`: alternative version-1 flat-contract dataset; all rows are validated before any case runs.
- `--output DIR`: parent for a new timestamp+UUID run directory. Existing reports are never overwritten.
- Exit **0**: all cases PASS/SAFE_REJECTION; **1**: one or more quality/runtime failures; **2**: invalid CLI/dataset, unavailable model/framework, build/setup error.

For technical setup failure before a suite starts there is no invented inference report. The error and nonzero exit are the evidence. Native mode reads the shared fixture catalog only to validate cross-mode dataset references; it never uses those responses for generation. Native mode cannot succeed with fixture JSON: it rejects `--fixtures`, requires the verified GGUF/framework, and checks a completed native-call witness for every passing case. Preflight rejection before a native call is marked RUNTIME_FAILURE/not executed in native mode, not claimed as GGUF success. The fixture mode can test that semantic preflight independently.

## Production code, not another interpreter

`build.py` passes these original file paths directly to `swiftc`:

- Nudge/LLMReminderIntent.swift: current prompt, dynamic GBNF, raw decoder, intent normalization, preference rules, consistency checks, LocalLLMInterpreter, metrics and token budgets.
- Nudge/ReminderInterpreter.swift: transcript repair, RuleBasedInterpreter evidence, InterpretationContext and ReminderDraft.
- Nudge/RecurrenceRule.swift and Nudge/TaskDateRules.swift: recurrence validation, first future date and date precision/defaults.

Only platform adapters are generated in ignored build storage, with checked source-boundary markers:

1. LLMDiagnostics.swift is compiled up to its observable UI owner, preserving real runtime controls/memory metrics/history implementation; the unused Observation import is removed for CommandLineTools-only Macs.
2. The actual AlarmSound enum/default is compiled up to the ActivityKit property. No default is hardcoded in the lab.
3. A tiny `Reminder.ValidationError.pastDate` error tag replaces only the SwiftData entity dependency of TaskDateRules. No Reminder persistence behavior is implemented or claimed tested.
4. Native mode compiles the complete **current production LlamaRuntime.swift**, changing exactly the simulator GPU-offload conditional to the macOS conditional in the generated adapter. There is no separate inference loop. Runtime/model loading, ChatML, non-thinking assistant suffix, tokenizer, GBNF sampler order, greedy, context **2048**, input **1536**, output **512**, batch/microbatch **64**, **4 threads**, memory reset, deadlines and cleanup stay production code.

Source and adapter/build-script SHA-256 hashes, compiler version, host architecture and runtime binary hash are saved in each run's `build-info.json`. Binary cache invalidates when any input changes. There are no production file edits in this development-tool change. New portable contracts compile alongside these domain sources but remain outside the shipping app target. If a checked platform boundary changes, the build fails and requires auditing the adapter.

## Oracles and scoring

Datasets/regression.json contains **51 independently specified synthetic commands**, fixed current instants/time zones/locales/Calendar availability, exact expected title/date/precision/alarm/Calendar/recurrence, or allowed semantic rejection codes. Foundation weekday numbering stays Sunday=1, Monday=2, Friday=6. Expected dates do not use the computer clock. Smoke IDs reference the same oracles, avoiding duplicated expectations.

Dataset version and contract are explicit. `--contract flat` (default), `typed`, and `spans` share these unchanged final-draft oracles. Unknown contracts abort. Each new format has an independent decoder and semantic resolver; see CONTRACTS.md.

Flat generation always goes through LocalLLMInterpreter and the production final `ReminderDraft.validated` path. Exact final fields, including date instant and recurrence interval/weekdays/monthDay, are compared. JSON syntax/decodability alone does not count as correct. Original generation is stored separately so a corrected model action is visible rather than attributed to Qwen.

| Classification | Meaning |
|---|---|
| PASS | Accepted draft matches every oracle field and required diagnostic note |
| SAFE_REJECTION | Rejection oracle matches a permitted semantic error; no technical failure |
| FALSE_REJECTION | Expected draft was rejected, or refusal failed the oracle's allowed-reason check |
| WRONG_ACCEPTANCE | Accepted draft differs in any field |
| UNEXPECTED_SUCCESS | Accepted a rejection-only command |
| RUNTIME_FAILURE | Generation failed technically, or native inference was not executed |

`self-test` checks wrong dates, omitted time, incorrect alarm, all classification branches, dataset validation, missing GGUF, latency percentile behavior, and original reported JSON going through the real Swift path. The default fixture suite also exercises normalizer/date/recurrence behavior. Expected values are fixed by product semantics; model responses must never be used to adjust them merely to improve a score.

## Reports and privacy

Each run produces `results.jsonl`, `report.md`, `dataset.json`, `build-info.json`. JSONL is flushed after each attempt (partial runs remain inspectable). The final report lists every case, field differences, categories, total/correct counts and all six classifications. Mean/conventional median/p95 (nearest-rank) use available **native runtime** metrics, including failures; missing metrics are unavailable, never zero. Fixture latency is not represented as native performance. Cold/warm load, prefill, generation, full runtime, tokens, memory, original JSON, normalized input and production diagnostic ID/profile/normalizations are retained.

Reports contain full input and generated text, regardless of the app's Settings privacy toggle: these are explicitly run development experiments with synthetic data. Reports/runs, build output and GGUF are ignored by Git. Do not use personal dictation or upload private reports casually. No telemetry/upload exists in the CLI; CI uploads only reports for checked-in synthetic fixture datasets. Interruption may leave JSONL without a final Markdown report; rerunning creates a new run ID rather than overwriting evidence.

## CI and limits

The existing Simulator job runs harness checks, fixture smoke and the **complete standard fixture regression as required checks**, with no framework/model download. The full suite has no continue-on-error: any nonzero exit fails CI. Its outcome goes to the Actions summary and reports to `LLM-Lab-Fixtures`. Historical reported JSON remains a separate self-test input with asserted expected failures, not an all-green quality requirement. No additional runner is required. Native suites are manual on Mac.

This lab tests text extraction and Swift parameters. It cannot prove microphone quality, device Metal performance/memory, AlarmKit delivery/background behavior, EventKit persistence, SwiftData migration, widget launch or Sideloadly installation. Keep physical iPhone acceptance for those system integrations.
