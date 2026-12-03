# Nudge contract comparison

Mode: native

Serial contract blocks, fresh process/cold first load per block; warm model reuse within block; fixed order flat/typed/spans. Compilation excluded. No retries. CPU is not an iPhone benchmark.

| Metric | flat-0.6.0.6 | typed-v2 | spans-v2 |
|---|---:|---:|---:|
| attempts | 8 | 8 | 8 |
| PASS | 8 | 0 | 0 |
| SAFE_REJECTION | 0 | 0 | 0 |
| FALSE_REJECTION | 0 | 8 | 8 |
| WRONG_ACCEPTANCE | 0 | 0 | 0 |
| UNEXPECTED_SUCCESS | 0 | 0 | 0 |
| RUNTIME_FAILURE | 0 | 0 | 0 |
| jsonSyntaxRate | 1.000 | 1.000 | 1.000 |
| schemaRate | 1.000 | 1.000 | 1.000 |
| meanLatencyMS | 22187.407 | 11189.279 | 17956.254 |
| medianLatencyMS | 23618.608 | 11263.007 | 18164.176 |
| p95LatencyMS | 24889.798 | 15146.695 | 20890.846 |
| meanEndToEndMS | 22246.974 | 11197.817 | 17966.583 |
| meanLoadMS | 104.146 | 85.659 | 92.428 |
| meanPrefillMS | 13140.475 | 5021.632 | 4820.939 |
| meanGenerationMS | 8850.279 | 6030.613 | 12996.608 |
| meanFirstTokenMS | 13408.569 | 5232.194 | 5040.824 |
| meanSystemTokens | 758 | 254 | 242 |
| meanInputTokens | 828.250 | 324.250 | 312.250 |
| meanOutputTokens | 42.750 | 29.625 | 59.625 |
| meanResidentMB | 735.125 | 739.375 | 743.625 |
| meanSwiftMS | 27.829 | 2.121 | 3.716 |
| meanDecodeMS | 0.283 | 0.324 | 0.397 |
| meanResolveMS | unavailable | 1.797 | 3.319 |
| meanValidationMS | unavailable | unavailable | unavailable |
| normalizations | 3 | 1 | 1 |
| groundedButUnsupported | 0 | 0 | 0 |
| groundedButUnsupportedRate | unavailable | unavailable | unavailable |

- Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.
- Grounded spans are source-consistent annotations, not proof of correct model role classification.
- Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.

## Divergent cases

### every_five_minutes

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 2026-12-01T09:00:00Z")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### relative_45

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### speech_spaced_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### tomorrow_alarm_off

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

### tomorrow_milk_late_clock

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### undated_shop

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 10 утра")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### weekly_multiple

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

### weekly_sunday_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

## Error attribution

Decode failures belong to model/schema output. Grounding failures belong to extraction. Parser unsupported is a Swift coverage limit; field mismatches remain visible without automatically attributing them to either stage.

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
  }
}
```
