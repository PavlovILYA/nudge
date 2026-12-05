# Nudge contract comparison

Mode: fixture

Serial contract blocks, fresh process/cold first load per block; warm model reuse within block; fixed order flat/typed/spans. Compilation excluded. No retries. CPU is not an iPhone benchmark.

| Metric | flat-0.6.0.6 | typed-v2 | spans-v2 |
|---|---:|---:|---:|
| attempts | 51 | 51 | 51 |
| PASS | 41 | 41 | 41 |
| SAFE_REJECTION | 10 | 10 | 10 |
| FALSE_REJECTION | 0 | 0 | 0 |
| WRONG_ACCEPTANCE | 0 | 0 | 0 |
| UNEXPECTED_SUCCESS | 0 | 0 | 0 |
| RUNTIME_FAILURE | 0 | 0 | 0 |
| jsonSyntaxRate | 1.000 | 1.000 | 1.000 |
| schemaRate | 1.000 | 0.941 | 1.000 |
| meanLatencyMS | unavailable | unavailable | unavailable |
| medianLatencyMS | unavailable | unavailable | unavailable |
| p95LatencyMS | unavailable | unavailable | unavailable |
| meanEndToEndMS | unavailable | unavailable | unavailable |
| meanLoadMS | unavailable | unavailable | unavailable |
| meanPrefillMS | unavailable | unavailable | unavailable |
| meanGenerationMS | unavailable | unavailable | unavailable |
| meanFirstTokenMS | unavailable | unavailable | unavailable |
| meanSystemTokens | unavailable | unavailable | unavailable |
| meanInputTokens | unavailable | unavailable | unavailable |
| meanOutputTokens | unavailable | unavailable | unavailable |
| meanResidentMB | unavailable | unavailable | unavailable |
| meanSwiftMS | 28.065 | 3.600 | 6.027 |
| meanDecodeMS | 0.158 | 0.372 | 0.234 |
| meanResolveMS | unavailable | 3.419 | 5.785 |
| meanValidationMS | unavailable | 0.014 | 0.010 |
| normalizations | 10 | 3 | 3 |
| groundedButUnsupported | 0 | 0 | 2 |
| groundedButUnsupportedRate | unavailable | unavailable | 0.039 |

- Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.
- Grounded spans are source-consistent annotations, not proof of correct model role classification.
- Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.

## Divergent cases

## Error attribution

Decode failures belong to model/schema output. Grounding failures belong to extraction. Parser unsupported is a Swift coverage limit; field mismatches remain visible without automatically attributing them to either stage.

```json
{
  "flat-0.6.0.6": {
    "errorCodes": {
      "date_invalid": 5,
      "request_incomplete": 1,
      "model_reported_issues": 1,
      "date_past": 2,
      "parameters_conflict": 1
    },
    "fieldDifferences": {},
    "errorCategories": {}
  },
  "typed-v2": {
    "errorCodes": {
      "date_invalid": 5,
      "request_incomplete": 2,
      "date_past": 2,
      "parameters_conflict": 1
    },
    "fieldDifferences": {},
    "errorCategories": {}
  },
  "spans-v2": {
    "errorCodes": {
      "date_invalid": 5,
      "recurrence_unsupported": 1,
      "request_incomplete": 1,
      "date_past": 2,
      "parameters_conflict": 1
    },
    "fieldDifferences": {},
    "errorCategories": {}
  }
}
```
