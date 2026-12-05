# Nudge contract comparison

Mode: native

Serial native blocks; explicit saved/new origin and original run IDs retained. Cold/warm reloads are recorded per attempt (failures can unload the model). Compilation excluded; no retries. CPU is not an iPhone benchmark.

| Metric | typed-v3 | spans-v3 |
|---|---:|---:|
| attempts | 51 | 51 |
| nativeCalls | 51 | 51 |
| attemptedRuntimeCalls | 51 | 51 |
| nativeGenerationCalls | 51 | 51 |
| completedNativeGenerations | 51 | 51 |
| successfulNativeCalls | 11 | 29 |
| acceptedNativeCalls | 45 | 29 |
| rejectedNativeCalls | 6 | 22 |
| meanSuccessfulLatencyMS | 19259.663 | 15265.790 |
| medianSuccessfulLatencyMS | 19543.666 | 15594.148 |
| p95SuccessfulLatencyMS | 21303.460 | 17925.862 |
| meanAcceptedLatencyMS | 20604.246 | 15265.790 |
| medianAcceptedLatencyMS | 20240.673 | 15594.148 |
| p95AcceptedLatencyMS | 24027.693 | 17925.862 |
| meanRejectedLatencyMS | 22270.499 | 15375.578 |
| medianRejectedLatencyMS | 22047.546 | 15392.298 |
| p95RejectedLatencyMS | 25909.980 | 19487.557 |
| meanPreparationMS | 10.707 | 10.053 |
| PASS | 11 | 29 |
| SAFE_REJECTION | 6 | 8 |
| FALSE_REJECTION | 0 | 14 |
| WRONG_ACCEPTANCE | 30 | 0 |
| UNEXPECTED_SUCCESS | 4 | 0 |
| RUNTIME_FAILURE | 0 | 0 |
| jsonSyntaxRate | 1.000 | 1.000 |
| schemaRate | 1.000 | 1.000 |
| meanLatencyMS | 20800.276 | 15313.149 |
| medianLatencyMS | 20610.410 | 15441.436 |
| p95LatencyMS | 24420.831 | 19269.578 |
| meanEndToEndMS | 20829.859 | 15341.783 |
| meanLoadMS | 15.461 | 12.802 |
| meanPrefillMS | 10266.725 | 7936.673 |
| meanGenerationMS | 10482.994 | 7333.746 |
| meanFirstTokenMS | 10395.586 | 8053.068 |
| meanSystemTokens | 556 | 439 |
| meanInputTokens | 625.922 | 508.922 |
| meanOutputTokens | 51.039 | 36.510 |
| meanResidentMB | 694.118 | 700.882 |
| meanSwiftMS | 10.999 | 11.834 |
| meanDecodeMS | 1.006 | 0.361 |
| meanResolveMS | 9.980 | 11.458 |
| meanValidationMS | 0.015 | 0.027 |
| normalizations | 3 | 3 |
| groundedButUnsupported | 0 | 2 |
| groundedButUnsupportedRate | unavailable | 0.056 |

## Version deltas

| Pair | PASS delta | FR delta | WA delta | Fixed | Regressed | Mean ms delta |
|---|---:|---:|---:|---:|---:|---:|

Unsafe acceptance introduced from a refusal is REGRESSED; all per-case raw JSON, traces, and provenance are in comparison.json.

## Version transitions

| Case | Pair | Before | After | Change |
|---|---|---|---|---|

## Provenance

Policy: strict; identical code: True. Every allowed source hash difference is retained in comparison.json.

- Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.
- Grounded spans are source-consistent annotations, not proof of correct model role classification.
- Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.

## Divergent cases

### clock_evening_alarm

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Будильник, actual=Поставь будильник на 8 вечера

### clock_morning_rollover

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; date: expected=Optional(2026-12-02 05:00:00 +0000), actual=Optional(2026-12-01 15:00:00 +0000)

### conversational_prefix

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Забрать посылку, actual=Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

### daily_nine

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Делать зарядку, actual=Каждый день в 9 утра делать зарядку

### day_after_tomorrow

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Забрать посылку, actual=Послезавтра в 18:00 забрать посылку; date: expected=Optional(2026-12-03 15:00:00 +0000), actual=Optional(2026-12-02 15:00:00 +0000)

### day_no_calendar_available

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=3 декабря купить молока; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

### december_day

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=3 декабря купить молока; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

### dst_missing_wall_clock

- spans-v3: SAFE_REJECTION; ContractError(code: "date_invalid", detail: "Missing or ambiguous wall clock")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### every_five_minutes

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверять прибор, actual=Проверить прибор

### every_three_days

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждые 3 дня в 09:00 поливать цветы

### every_two_hours

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверять прибор, actual=Каждые 2 часа проверять прибор; date: expected=Optional(2026-12-01 11:00:00 +0000), actual=Optional(2026-12-01 09:02:00 +0000); recurrence.unit: expected=hours, actual=minutes

### every_two_weeks

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; recurrence.unit: expected=weeks, actual=days

### explicit_calendar_on

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=Купить молоко; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

### invalid_february

- spans-v3: SAFE_REJECTION; ContractError(code: "date_invalid", detail: "Impossible calendar date")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### invalid_hour

- spans-v3: SAFE_REJECTION; ContractError(code: "date_invalid", detail: "Invalid clock")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### midnight_tomorrow

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; date: expected=Optional(2026-12-01 21:00:00 +0000), actual=Optional(2026-12-01 20:59:00 +0000)

### monthly_fifth

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Оплатить счёт, actual=Пятого числа каждого месяца оплатить счёт

### past_named_day

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### relative_45

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверить духовку, actual=Через 45 минут проверить духовку

### relative_hour

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверить почту, actual=Через час проверить почту

### relative_ten_words

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить маме, actual=Напомни через десять минут позвонить маме

### speech_clean_noon

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

### speech_spaced_nine_thirty

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить маме, actual=Завтра в 9:30 позвонить маме

### speech_spaced_noon

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

### tomorrow_bread_early_clock

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить хлеб, actual=Напомни завтра в 10 утра купить хлеб

### tomorrow_milk_late_clock

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра

### weekly_friday

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждую пятницу в 20:00 поливать цветы

### weekly_monday

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Надеть штаны, actual=Каждый понедельник в 8 утра надеть штаны

### weekly_multiple

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом

### weekly_saturday

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждую субботу в 09:00 поливать цветы; date: expected=Optional(2026-12-05 06:00:00 +0000), actual=Optional(2026-12-04 06:00:00 +0000); recurrence.weekdays: expected=[7], actual=[6]

### weekly_sunday_noon

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме

### weekly_thursday

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждый четверг в 18:00 поливать цветы; date: expected=Optional(2026-12-03 15:00:00 +0000), actual=Optional(2026-12-04 15:00:00 +0000); recurrence.weekdays: expected=[5], actual=[6]

### weekly_tuesday

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждый вторник в 14:00 поливать цветы; date: expected=Optional(2026-12-01 11:00:00 +0000), actual=Optional(2026-12-04 11:00:00 +0000); recurrence.weekdays: expected=[3], actual=[6]

### weekly_wednesday

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Поливать цветы, actual=Каждую среду в 20:00 поливать цветы; date: expected=Optional(2026-12-02 17:00:00 +0000), actual=Optional(2026-12-04 17:00:00 +0000); recurrence.weekdays: expected=[4], actual=[6]

### zero_repeat

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: SAFE_REJECTION; ContractError(code: "date_invalid", detail: "Zero source interval")

## Error attribution

Stages identify where a failure surfaced, not its causal owner. Schema/grounding failures may originate in model output or source-aware grammar preparation. Parser unsupported is a Swift coverage limit; manual raw/request annotations distinguish correct refusals, extraction errors, and Swift defects. Field mismatches remain unassigned without that evidence.

```json
{
  "typed-v3": {
    "errorCodes": {
      "date_invalid": 2,
      "request_incomplete": 3,
      "date_past": 1
    },
    "fieldDifferences": {
      "title": 27,
      "date": 11,
      "recurrence.weekdays": 4,
      "recurrence.unit": 2,
      "Expected rejection; got a draft": 4
    },
    "errorCategories": {
      "title": 27,
      "date": 10,
      "time": 3,
      "recurrence": 6,
      "weekdays": 4
    }
  },
  "spans-v3": {
    "errorCodes": {
      "span_ungrounded": 14,
      "date_invalid": 4,
      "recurrence_unsupported": 1,
      "request_incomplete": 1,
      "date_past": 1,
      "parameters_conflict": 1
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 12,
      "Expected rejection; rejected with span_ungrounded": 2
    },
    "errorCategories": {
      "semantic_processing": 14
    }
  }
}
```
