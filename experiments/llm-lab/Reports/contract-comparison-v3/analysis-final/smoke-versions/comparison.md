# Nudge contract comparison

Mode: native

Serial native blocks; explicit saved/new origin and original run IDs retained. Cold/warm reloads are recorded per attempt (failures can unload the model). Compilation excluded; no retries. CPU is not an iPhone benchmark.

| Metric | flat-0.6.0.6 | typed-v2 | typed-v3 | spans-v2 | spans-v3 |
|---|---:|---:|---:|---:|---:|
| attempts | 8 | 8 | 8 | 8 | 8 |
| nativeCalls | 8 | 8 | 8 | 8 | 8 |
| attemptedRuntimeCalls | 8 | 8 | 8 | 8 | 8 |
| nativeGenerationCalls | 8 | 8 | 8 | 8 | 8 |
| completedNativeGenerations | 8 | 8 | 8 | 8 | 8 |
| successfulNativeCalls | 8 | 0 | 2 | 0 | 6 |
| acceptedNativeCalls | 8 | 0 | 8 | 0 | 6 |
| rejectedNativeCalls | 0 | 8 | 0 | 8 | 2 |
| meanSuccessfulLatencyMS | 22187.407 | unavailable | 20242.188 | unavailable | 16434.773 |
| medianSuccessfulLatencyMS | 23618.608 | unavailable | 20242.188 | unavailable | 17119.230 |
| p95SuccessfulLatencyMS | 24889.798 | unavailable | 22698.578 | unavailable | 17689.765 |
| meanAcceptedLatencyMS | 22187.407 | unavailable | 21796.849 | unavailable | 16434.773 |
| medianAcceptedLatencyMS | 23618.608 | unavailable | 22559.352 | unavailable | 17119.230 |
| p95AcceptedLatencyMS | 24889.798 | unavailable | 28597.459 | unavailable | 17689.765 |
| meanRejectedLatencyMS | unavailable | 11189.279 | unavailable | 17956.254 | 15286.376 |
| medianRejectedLatencyMS | unavailable | 11263.007 | unavailable | 18164.176 | 15286.376 |
| p95RejectedLatencyMS | unavailable | 15146.695 | unavailable | 20890.846 | 17113.771 |
| meanPreparationMS | unavailable | unavailable | 10.553 | unavailable | 11.538 |
| PASS | 8 | 0 | 2 | 0 | 6 |
| SAFE_REJECTION | 0 | 0 | 0 | 0 | 0 |
| FALSE_REJECTION | 0 | 8 | 0 | 8 | 2 |
| WRONG_ACCEPTANCE | 0 | 0 | 6 | 0 | 0 |
| UNEXPECTED_SUCCESS | 0 | 0 | 0 | 0 | 0 |
| RUNTIME_FAILURE | 0 | 0 | 0 | 0 | 0 |
| jsonSyntaxRate | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| schemaRate | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| meanLatencyMS | 22187.407 | 11189.279 | 21796.849 | 17956.254 | 16147.674 |
| medianLatencyMS | 23618.608 | 11263.007 | 22559.352 | 18164.176 | 17024.354 |
| p95LatencyMS | 24889.798 | 15146.695 | 28597.459 | 20890.846 | 17689.765 |
| meanEndToEndMS | 22246.974 | 11197.817 | 21829.876 | 17966.583 | 16191.558 |
| meanLoadMS | 104.146 | 85.659 | 103.877 | 92.428 | 92.505 |
| meanPrefillMS | 13140.475 | 5021.632 | 10505.078 | 4820.939 | 8385.211 |
| meanGenerationMS | 8850.279 | 6030.613 | 11089.474 | 12996.608 | 7591.044 |
| meanFirstTokenMS | 13408.569 | 5232.194 | 10785.116 | 5040.824 | 8661.615 |
| meanSystemTokens | 758 | 254 | 556 | 242 | 439 |
| meanInputTokens | 828.250 | 324.250 | 626.250 | 312.250 | 509.250 |
| meanOutputTokens | 42.750 | 29.625 | 51.875 | 59.625 | 37.625 |
| meanResidentMB | 735.125 | 739.375 | 707.875 | 743.625 | 757.750 |
| meanSwiftMS | 27.829 | 2.121 | 12.424 | 3.716 | 15.077 |
| meanDecodeMS | 0.283 | 0.324 | 1.880 | 0.397 | 0.574 |
| meanResolveMS | unavailable | 1.797 | 10.491 | 3.319 | 14.490 |
| meanValidationMS | unavailable | unavailable | 0.053 | unavailable | 0.016 |
| normalizations | 3 | 1 | 1 | 1 | 1 |
| groundedButUnsupported | 0 | 0 | 0 | 0 | 0 |
| groundedButUnsupportedRate | unavailable | unavailable | unavailable | unavailable | 0.000 |

## Version deltas

| Pair | PASS delta | FR delta | WA delta | Fixed | Regressed | Mean ms delta |
|---|---:|---:|---:|---:|---:|---:|
| typed-v2 -> typed-v3 | 2 | -8 | 6 | 2 | 6 | 10607.570 |
| spans-v2 -> spans-v3 | 6 | -6 | 0 | 6 | 0 | -1808.580 |

Unsafe acceptance introduced from a refusal is REGRESSED; all per-case raw JSON, traces, and provenance are in comparison.json.

## Version transitions

| Case | Pair | Before | After | Change |
|---|---|---|---|---|
| every_five_minutes | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| relative_45 | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| speech_spaced_noon | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| tomorrow_alarm_off | typed-v2 → typed-v3 | FALSE_REJECTION | PASS | IMPROVED |
| tomorrow_milk_late_clock | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| undated_shop | typed-v2 → typed-v3 | FALSE_REJECTION | PASS | IMPROVED |
| weekly_multiple | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| weekly_sunday_noon | typed-v2 → typed-v3 | FALSE_REJECTION | WRONG_ACCEPTANCE | REGRESSED |
| every_five_minutes | spans-v2 → spans-v3 | FALSE_REJECTION | FALSE_REJECTION | UNCHANGED |
| relative_45 | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |
| speech_spaced_noon | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |
| tomorrow_alarm_off | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |
| tomorrow_milk_late_clock | spans-v2 → spans-v3 | FALSE_REJECTION | FALSE_REJECTION | UNCHANGED |
| undated_shop | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |
| weekly_multiple | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |
| weekly_sunday_noon | spans-v2 → spans-v3 | FALSE_REJECTION | PASS | IMPROVED |

## Provenance

Policy: history; identical code: False. Every allowed source hash difference is retained in comparison.json.

- Legacy configuration derived from audited build.py 8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f and LlamaRuntime.swift dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b at pinned git 2e0c0de; exact prompt/grammar hashes and sourceCommit unavailable unless separately reconstructed.

- Legacy CPU adapter SHA256 5ae5875b3f4424196caee6b98c024c230d6d02534252dfb9c480cab7cfcefb02 reconstructed from 2e0c0de:LlamaRuntime.swift using the exact audited build.py simulator-to-macOS CPU substitution; original manifest remains untouched.

- Comparison.swift 897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5 has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.

- Comparison.swift 62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.

- Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.
- Grounded spans are source-consistent annotations, not proof of correct model role classification.
- Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.

## Divergent cases

### every_five_minutes

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 2026-12-01T09:00:00Z")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверять прибор, actual=Проверить прибор

### relative_45

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверить духовку, actual=Через 45 минут проверить духовку

### speech_spaced_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

### tomorrow_alarm_off

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

- spans-v3: PASS; draft differs

- typed-v3: PASS; draft differs

### tomorrow_milk_late_clock

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра

### undated_shop

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 10 утра")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: PASS; draft differs

### weekly_multiple

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом

### weekly_sunday_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме

## Error attribution

Stages identify where a failure surfaced, not its causal owner. Schema/grounding failures may originate in model output or source-aware grammar preparation. Parser unsupported is a Swift coverage limit; manual raw/request annotations distinguish correct refusals, extraction errors, and Swift defects. Field mismatches remain unassigned without that evidence.

```json
{
  "flat-0.6.0.6": {
    "errorCodes": {},
    "fieldDifferences": {},
    "errorCategories": {}
  },
  "typed-v2": {
    "errorCodes": {
      "parameters_conflict": 7,
      "source_temporal_omitted": 1
    },
    "fieldDifferences": {
      "Expected draft; rejected with parameters_conflict": 7,
      "Expected draft; rejected with source_temporal_omitted": 1
    },
    "errorCategories": {
      "parameter_conflict": 7,
      "semantic_processing": 1
    }
  },
  "typed-v3": {
    "errorCodes": {},
    "fieldDifferences": {
      "title": 6
    },
    "errorCategories": {
      "title": 6
    }
  },
  "spans-v2": {
    "errorCodes": {
      "span_ungrounded": 8
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 8
    },
    "errorCategories": {
      "semantic_processing": 8
    }
  },
  "spans-v3": {
    "errorCodes": {
      "span_ungrounded": 2
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 2
    },
    "errorCategories": {
      "semantic_processing": 2
    }
  }
}
```
