# Optimization 2: actual Qwen results

30 attempts;30 completed; clean source manifests equal pinned git/current compiled inputs before third-iteration edits; exact requests present; runner finished once exit1 for measured Flat quality failure

All model settings, model/runtime pins, compiler/architecture and shared source contexts/oracles match. No inference repetition or fixture substitution. Original JSONL/Requests/build snapshots retained under native/. Published v1–v3 and iteration1 artifacts unchanged.

## All measured cases (different populations)

| Contract | Iteration | PASS | SAFE | FR | Runtime | System tokens | Input mean | Output mean | Inference mean/median/p95 ms | Prompt bytes |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---|---:|
| flat-opt | 1 | 3 | 4 | 2 | 1 | 314 | 385.90 | 38.90 | 17132.35/11088.48/60633.57 | 1443 |
| flat-opt | 2 | 6 | 3 | 1 | 0 | 127 | 199.00 | 25.40 | 7829.21/7722.52/10767.48 | 684 |
| typed | 1 | 6 | 4 | 0 | 0 | 293 | 364.90 | 34.50 | 12182.92/12121.29/15998.29 | 1295 |
| typed | 2 | 7 | 3 | 0 | 0 | 309 | 381.00 | 30.60 | 14998.10/15085.80/20585.82 | 1378 |
| spans | 1 | 6 | 4 | 0 | 0 | 242 | 313.90 | 19.40 | 8533.09/8109.98/13402.59 | 1133 |
| spans | 2 | 7 | 3 | 0 | 0 | 180 | 252.00 | 17.90 | 8872.51/8605.98/12174.04 | 858 |

No WRONG_ACCEPTANCE or UNEXPECTED_SUCCESS in either subset. Denominators differ; the matched comparison below is authoritative for version deltas.

## Same8 IDs, same oracles and contexts

| Contract | PASS1→2 | SAFE1→2 | FR1→2 | Runtime1→2 | Mean inference1→2 ms | Output tokens1→2 |
|---|---|---|---|---|---|---|
| flat-opt | 2→4 | 3→3 | 2→1 | 1→0 | 18901.19→8030.59 | 44.50→26.00 |
| typed | 5→5 | 3→3 | 0→0 | 0→0 | 12379.87→15100.01 | 34.38→31.00 |
| spans | 5→5 | 3→3 | 0→0 | 0→0 | 8560.07→8939.13 | 19.75→18.12 |

| Case | Flat-opt1→2 | Typed4→5 | Spans4→5 |
|---|---|---|---|
| heldout_r01 | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION | SAFE_REJECTION→SAFE_REJECTION |
| heldout_v03 | FALSE_REJECTION→PASS | PASS→PASS | PASS→PASS |
| heldout_v06 | PASS→PASS | PASS→PASS | PASS→PASS |
| heldout_v07 | PASS→FALSE_REJECTION | PASS→PASS | PASS→PASS |
| tomorrow_milk_late_clock | FALSE_REJECTION→PASS | PASS→PASS | PASS→PASS |
| undated_shop | RUNTIME_FAILURE→PASS | PASS→PASS | PASS→PASS |

New literal_company_letter/dated_company_letter:2PASS for each current contract, evaluated separately. Not claimed as improvements over unmeasured older versions.

## Field-level causes

- Fixed Flat undated timeout and two gratuitous-issues refusals: supported-source grammar now has no issues/string loop and no invented weekday, and requires explicit alarm/calendar. Compound-control title is exactly source-derived. Calendar date/time/preferences on accepted cases match the oracle.
- Remaining/regressed Flat heldout_v07: model interval2 instead of every-month1 causes parameters_conflict (FALSE_REJECTION); first iteration emitted1 and passed. Grammar still permits arbitrary positive amount. Same root cause hidden by PASS at heldout_v06: raw weekly interval2 normalized to1 by Swift. Source normalization explicitly records weekly_interval_corrected_from_source. These are model amount errors permitted by GBNF, not decoder or calendar bugs. Do not count weekly PASS as correct raw JSON.
- Typed-v5 valid outputs: schedule/date/time/weekly/monthly/preferences correct; raw impossible sources now reject without fabricated today/23:10/ordinary-Friday fields. Generic reason ambiguous is less specific than source-derived date_invalid/recurrence_unsupported returned by Swift. It is an allowed rejection, not an accepted wrong schedule; no model-value correction inferred from PASS.
- Spans-v5: inspected raw roles contain the exact normalized-source temporal/control fragments, including invalid source values; no hallucinated action/fields. Swift preserves company-letter action and safely rejects invalid source. No remaining observed defect, so third iteration does not change successful Typed/Spans implementations.

## Iteration3 decision

Only Flat generation changes: bind interval and elapsed amount literals to the already parsed source number, including implicit every-one. Keep decoder/normalization/value validation strict; no filling from oracle or accepting wrong JSON. Production Flat untouched. Preserve Typed-v5/Spans-v5 byte-for-byte; extend native coverage on10 shared cases (remaining monthly failure, hidden weekly repair,8 cases not measured by current versions).30 serial generations, not full regression. At most3 optimization iterations; assess after this run, no automatic fourth iteration.

Third-run duration estimate uses these measured second-run means on30attempts plus observed checksum/process overhead; new expressions/output lengths and cold/warm conditions can change it.

Prompt UTF8 bytes1→2:Flat1443→684,Typed1295→1378,Spans1133→858. Actual system tokens314→127,293→309,242→180 respectively. On the matched8, shorter Spans input did NOT improve mean latency (8.56→8.94s); Typed grew12.38→15.10s. Flat18.90→8.03s includes elimination of the original timeout. CPU/order/cache/thermal factors were not independently isolated; do not infer a general iPhone speed improvement.
