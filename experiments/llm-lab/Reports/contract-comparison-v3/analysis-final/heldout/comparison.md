# Nudge contract comparison

Mode: native

Serial native blocks; explicit saved/new origin and original run IDs retained. Cold/warm reloads are recorded per attempt (failures can unload the model). Compilation excluded; no retries. CPU is not an iPhone benchmark.

| Metric | flat-0.6.0.6 | typed-v3 | spans-v3 |
|---|---:|---:|---:|
| attempts | 16 | 16 | 16 |
| nativeCalls | 15 | 16 | 16 |
| attemptedRuntimeCalls | 15 | 16 | 16 |
| nativeGenerationCalls | 15 | 16 | 16 |
| completedNativeGenerations | 13 | 16 | 16 |
| successfulNativeCalls | 3 | 1 | 3 |
| acceptedNativeCalls | 4 | 12 | 3 |
| rejectedNativeCalls | 11 | 4 | 13 |
| meanSuccessfulLatencyMS | 23561.725 | 18064.577 | 15163.278 |
| medianSuccessfulLatencyMS | 22200.039 | 18064.577 | 15594.150 |
| p95SuccessfulLatencyMS | 26804.301 | 18064.577 | 17190.407 |
| meanAcceptedLatencyMS | 23892.164 | 21240.872 | 15163.278 |
| medianAcceptedLatencyMS | 23541.760 | 21567.051 | 15594.150 |
| p95AcceptedLatencyMS | 26804.301 | 26952.130 | 17190.407 |
| meanRejectedLatencyMS | 31691.953 | 21283.083 | 18229.301 |
| medianRejectedLatencyMS | 25390.769 | 21039.834 | 18286.619 |
| p95RejectedLatencyMS | 60446.067 | 23046.724 | 22014.234 |
| meanPreparationMS | unavailable | 10.325 | 9.948 |
| PASS | 3 | 1 | 3 |
| SAFE_REJECTION | 2 | 4 | 4 |
| FALSE_REJECTION | 7 | 0 | 9 |
| WRONG_ACCEPTANCE | 1 | 7 | 0 |
| UNEXPECTED_SUCCESS | 0 | 4 | 0 |
| RUNTIME_FAILURE | 3 | 0 | 0 |
| jsonSyntaxRate | 0.867 | 1.000 | 1.000 |
| schemaRate | 0.867 | 1.000 | 1.000 |
| meanLatencyMS | 29612.009 | 21251.425 | 17654.422 |
| medianLatencyMS | 25099.818 | 21465.587 | 18014.520 |
| p95LatencyMS | 60446.067 | 26952.130 | 22014.234 |
| meanEndToEndMS | 27812.542 | 21283.556 | 17686.445 |
| meanLoadMS | 152.046 | 41.927 | 40.678 |
| meanPrefillMS | 13612.250 | 10035.830 | 8453.120 |
| meanGenerationMS | 15748.048 | 11119.027 | 9092.452 |
| meanFirstTokenMS | 13904.835 | 10204.147 | 8641.420 |
| meanSystemTokens | 758 | 556 | 439 |
| meanInputTokens | 830.800 | 629.250 | 512.250 |
| meanOutputTokens | 74.200 | 54.188 | 41.875 |
| meanResidentMB | 716.200 | 735.125 | 709 |
| meanSwiftMS | 27.922 | 9.311 | 14.736 |
| meanDecodeMS | 0.505 | 0.978 | 0.523 |
| meanResolveMS | unavailable | 8.323 | 14.055 |
| meanValidationMS | unavailable | 0.015 | 0.843 |
| normalizations | 3 | 0 | 0 |
| groundedButUnsupported | 0 | 0 | 0 |
| groundedButUnsupportedRate | unavailable | unavailable | 0.000 |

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

### heldout_r01

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

- spans-v3: SAFE_REJECTION; ContractError(code: "date_invalid", detail: "Impossible calendar date")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### heldout_r02

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### heldout_r03

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: SAFE_REJECTION; ContractError(code: "date_past", detail: "Past requested date")

### heldout_r04

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

- spans-v3: SAFE_REJECTION; ContractError(code: "date_past", detail: "Past requested date")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### heldout_r05

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: SAFE_REJECTION; ContractError(code: "request_incomplete", detail: "Multiple source temporal conditions")

### heldout_r07

- flat-0.6.0.6: RUNTIME_FAILURE; conflictingFields("Conflicting explicit preferences in source")

- spans-v3: SAFE_REJECTION; ContractError(code: "parameters_conflict", detail: "Conflicting preferences")

- typed-v3: SAFE_REJECTION; ContractError(code: "parameters_conflict", detail: "Conflicting preferences")

### heldout_r08

- flat-0.6.0.6: SAFE_REJECTION; clarify

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: UNEXPECTED_SUCCESS; Expected rejection; got a draft

### heldout_v01

- flat-0.6.0.6: RUNTIME_FAILURE; runtime_timeout: The local model took too long to respond.

- spans-v3: PASS; draft differs

- typed-v3: PASS; draft differs

### heldout_v02

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("Model date differs from unambiguous rule-based date")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Продлить абонемент, actual=12 января 2027 года продлить абонемент, добавь в календарь; date: expected=Optional(2027-01-11 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

### heldout_v03

- flat-0.6.0.6: WRONG_ACCEPTANCE; title: expected=Отправить чертёж, actual=Отправить чертёж без будильника и без календаря

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Отправить чертёж, actual=Завтра в 16:25 отправить чертёж без будильника и без календаря

### heldout_v04

- flat-0.6.0.6: PASS; draft differs

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Забрать костюм из ателье, actual=В 07:40 забрать костюм из ателье

### heldout_v05

- flat-0.6.0.6: PASS; draft differs

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Достать тесто, actual=Через 95 минут достать тесто

### heldout_v06

- flat-0.6.0.6: PASS; draft differs

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Разбирать архив, actual=Каждый четверг и субботу в 19:15 разбирать архив; date: expected=Optional(2026-12-03 16:15:00 +0000), actual=Optional(2026-12-04 16:15:00 +0000); recurrence.weekdays: expected=[5, 7], actual=[6, 7]

### heldout_v07

- flat-0.6.0.6: FALSE_REJECTION; conflictingFields("weekdays/monthDay do not match repeatUnit")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Передавать показания воды, actual=17 числа каждого месяца передавать показания воды

### heldout_v08

- flat-0.6.0.6: RUNTIME_FAILURE; runtime_timeout: The local model took too long to respond.

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Протирать датчик, actual=Каждые 3 часа протирать датчик без календаря; date: expected=Optional(2026-12-01 12:00:00 +0000), actual=Optional(2026-12-01 09:03:00 +0000); recurrence.unit: expected=hours, actual=minutes

## Error attribution

Stages identify where a failure surfaced, not its causal owner. Schema/grounding failures may originate in model output or source-aware grammar preparation. Parser unsupported is a Swift coverage limit; manual raw/request annotations distinguish correct refusals, extraction errors, and Swift defects. Field mismatches remain unassigned without that evidence.

```json
{
  "flat-0.6.0.6": {
    "errorCodes": {
      "runtime_timeout": 2,
      "parameters_conflict": 9,
      "request_incomplete": 1
    },
    "fieldDifferences": {
      "Inference did not complete": 3,
      "Expected draft; rejected with parameters_conflict": 2,
      "title": 1,
      "Expected rejection; rejected with parameters_conflict": 5
    },
    "errorCategories": {
      "runtime": 2,
      "parameter_conflict": 8,
      "title": 1
    }
  },
  "typed-v3": {
    "errorCodes": {
      "date_past": 1,
      "request_incomplete": 2,
      "parameters_conflict": 1
    },
    "fieldDifferences": {
      "title": 7,
      "date": 3,
      "recurrence.weekdays": 1,
      "recurrence.unit": 1,
      "Expected rejection; got a draft": 4
    },
    "errorCategories": {
      "date": 2,
      "title": 7,
      "recurrence": 2,
      "weekdays": 1,
      "time": 1
    }
  },
  "spans-v3": {
    "errorCodes": {
      "span_ungrounded": 9,
      "date_invalid": 1,
      "date_past": 1,
      "parameters_conflict": 2
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 5,
      "Expected rejection; rejected with span_ungrounded": 4
    },
    "errorCategories": {
      "semantic_processing": 9
    }
  }
}
```
