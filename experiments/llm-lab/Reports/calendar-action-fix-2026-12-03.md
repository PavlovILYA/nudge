# Calendar action extraction fix — 2026-12-03

App version remains **0.6.0.6**. Production change is confined to `LLMReminderIntent.sourceEvidence` in Nudge/LLMReminderIntent.swift. Prompt, GBNF, model/runtime, diagnostics/privacy, UI, persisted schema and system integrations are unchanged.

## Confirmed cause and fix

For `3 декабря купить молока, добавь в календарь`, the model/fixture already supplied the correct title `Купить молока`. Source evidence removed negative preference clauses, but left positive Calendar instructions; `action_preserved_from_source_spans` then preferred the polluted action over the correct model title. This was a Swift normalization defect, not incorrect JSON from that fixture.

Action evidence now removes clear trailing control clauses separated by punctuation or a conjunction, including `добавь/запиши [это/задачу/напоминание/событие] в календарь`, explicit alarm-on and supported negative preferences. Infinitive actions such as `добавить встречу в календарь` are not control clauses. Bare negative/default modifiers remain supported, but potentially literal qualifiers after a named alarm/calendar object are preserved. Quoted sources conservatively skip this control-clause stripping. Full source text is unchanged and still drives explicit preference validation; action-span correction remains enabled.

Regression self-tests add conjunction-based Calendar/alarm on/off, literal `календарь` / `будильник`, an infinitive Calendar action, quoted positive/negative instructions, and an alarm-object qualifier. Existing unchanged dataset cases cover explicit_calendar_on, tomorrow alarm-off and the multi-weekday sports action. A pre-fix self-test reproduced the polluted conjunction title; the post-fix checks pass.

## Results

| Command | Cases | PASS | SAFE_REJECTION | FALSE_REJECTION | WRONG_ACCEPTANCE | UNEXPECTED_SUCCESS | RUNTIME_FAILURE | Exit |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `./lab self-test` | classifier + boundary tests | — | — | — | — | — | — | 0 |
| `./lab test --mode fixture` | 51 | 41 | 10 | 0 | 0 | 0 | 0 | 0 |
| `./lab test --mode fixture --suite smoke` | 8 | 8 | 0 | 0 | 0 | 0 | 0 | 0 |
| `./lab test --mode fixture --fixtures Fixtures/reported.json` | 51 | 36 | 10 | 5 | 0 | 0 | 0 | 1 (intentional) |

The `explicit_calendar_on` result is exactly `Купить молока`, day-only **2026-12-02T21:00:00Z** (December 3, Europe/Moscow), Calendar on, alarm off. Its oracle and all 51 dataset rows are unchanged. Historical JSON files are unchanged: missing clocks, mixed fields and malformed JSON continue to fail their valid-command oracles. Self-tests assert these historical failures and original JSON retention.

Verified local reports:

- Full fixture: `Reports/runs/2026-12-03T11-35-36Z-323DC76F/report.md` / `results.jsonl`.
- Historical overlay: `Reports/runs/2026-12-03T11-35-41Z-7989B000/report.md` / `results.jsonl`.

Later verification repeats use separate run IDs. These are local ignored outputs; the curated report contains only synthetic data. Original [baseline](baseline-2026-12-03.md) is not edited or replaced.

## CI and scope

The full standard fixture regression is now required in the existing Simulator job, without continue-on-error. Harness self-tests and smoke remain required; synthetic reports are uploaded even on failure. No GGUF/native benchmark download or new runner is introduced. CI outcome must be checked separately; local fixture success is not a claim about a completed pipeline.

The constructed extra-dayOffset interval-recurrence validator gap remains a future task. It is not changed here. No new native GGUF benchmark or physical iPhone test is claimed for this focused Swift fix.
