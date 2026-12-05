# Optimization3: completed attempt records, not30 completed generations

30 attempt rows,30 actual calls,28 completed,2 runtime_timeout partials retained; each block clean pinned-source manifest matched checkout before changes; no retries

| Contract | Iteration | PASS | SAFE | FR | Runtime | Completed | Mean/median/p95 ms | System/Input/Output tokens |
|---|---:|---:|---:|---:|---:|---:|---|---|
| flat-opt-v1 | 1 | 3 | 4 | 2 | 1 | 9 | 17132.3/11088.5/60633.6 | 314/385.90/38.90 |
| flat-opt-v2 | 2 | 6 | 3 | 1 | 0 | 10 | 7829.2/7722.5/10767.5 | 127/199.00/25.40 |
| flat-opt-v3 | 3 | 8 | 2 | 0 | 0 | 10 | 14761.8/11967.1/29994.3 | 127/197.80/23.40 |
| typed-v4 | 1 | 6 | 4 | 0 | 0 | 10 | 12182.9/12121.3/15998.3 | 293/364.90/34.50 |
| typed-v5 | 2 | 7 | 3 | 0 | 0 | 10 | 14998.1/15085.8/20585.8 | 309/381.00/30.60 |
| typed-v5 | 3 | 6 | 2 | 2 | 0 | 10 | 17721.3/16840.7/26965.5 | 309/379.80/29.70 |
| spans-v4 | 1 | 6 | 4 | 0 | 0 | 10 | 8533.1/8110.0/13402.6 | 242/313.90/19.40 |
| spans-v5 | 2 | 7 | 3 | 0 | 0 | 10 | 8872.5/8606.0/12174.0 | 180/252.00/17.90 |
| spans-v5 | 3 | 6 | 2 | 0 | 2 | 8 | 30582.4/17958.1/73758.5 | 180/250.80/14.50 |

Populations differ (iteration1=6valid/4invalid,2=7/3,3=8/2). No wrong/unexpected acceptances observed; this does not prove complete safety. Native runtime failures remain failures, not false/safe refusals. Original JSONL/Requests/context/oracle/metrics/memory samples are retained in native/.

## Matched cases only

### 1->2

| Contract | Case | Before | After |
|---|---|---|---|
| flat-opt | heldout_r01 | SAFE_REJECTION | SAFE_REJECTION |
| flat-opt | heldout_r02 | SAFE_REJECTION | SAFE_REJECTION |
| flat-opt | heldout_r08 | SAFE_REJECTION | SAFE_REJECTION |
| flat-opt | heldout_v03 | FALSE_REJECTION | PASS |
| flat-opt | heldout_v06 | PASS | PASS |
| flat-opt | heldout_v07 | PASS | FALSE_REJECTION |
| flat-opt | tomorrow_milk_late_clock | FALSE_REJECTION | PASS |
| flat-opt | undated_shop | RUNTIME_FAILURE | PASS |
| typed | heldout_r01 | SAFE_REJECTION | SAFE_REJECTION |
| typed | heldout_r02 | SAFE_REJECTION | SAFE_REJECTION |
| typed | heldout_r08 | SAFE_REJECTION | SAFE_REJECTION |
| typed | heldout_v03 | PASS | PASS |
| typed | heldout_v06 | PASS | PASS |
| typed | heldout_v07 | PASS | PASS |
| typed | tomorrow_milk_late_clock | PASS | PASS |
| typed | undated_shop | PASS | PASS |
| spans | heldout_r01 | SAFE_REJECTION | SAFE_REJECTION |
| spans | heldout_r02 | SAFE_REJECTION | SAFE_REJECTION |
| spans | heldout_r08 | SAFE_REJECTION | SAFE_REJECTION |
| spans | heldout_v03 | PASS | PASS |
| spans | heldout_v06 | PASS | PASS |
| spans | heldout_v07 | PASS | PASS |
| spans | tomorrow_milk_late_clock | PASS | PASS |
| spans | undated_shop | PASS | PASS |
### 2->3

| Contract | Case | Before | After |
|---|---|---|---|
| flat-opt | heldout_v06 | PASS | PASS |
| flat-opt | heldout_v07 | FALSE_REJECTION | PASS |
| typed | heldout_v06 | PASS | PASS |
| typed | heldout_v07 | PASS | PASS |
| spans | heldout_v06 | PASS | PASS |
| spans | heldout_v07 | PASS | PASS |
### 1->3

| Contract | Case | Before | After |
|---|---|---|---|
| flat-opt | heldout_v06 | PASS | PASS |
| flat-opt | heldout_v07 | PASS | PASS |
| typed | heldout_v06 | PASS | PASS |
| typed | heldout_v07 | PASS | PASS |
| spans | heldout_v06 | PASS | PASS |
| spans | heldout_v07 | PASS | PASS |

## New coverage

Iteration2 added literal_company_letter and dated_company_letter:2PASS each, no older-version native comparison invented. Iteration3 expanded current-version coverage on8 existing corpus cases:Flat6PASS/2SAFE;Typed4PASS/2SAFE/2FR;Spans4PASS/2SAFE/2runtime. Both repeated monthly/weekly cases pass for all3; the Flat monthly iteration2 regression is fixed, weekly raw interval now1 and no normalization is needed. There are no matched-case regressions2→3; newly exposed coverage failures are listed separately.

## Causes and pre-regression decision

- Flat-opt-v3 passes8valid+2invalid. Raw source amounts, monthly/weekly rules and preferences match; known monthly false rejection and hidden weekly amount repair eliminated. Keep Flat unchanged.
- Typed-v5 emits correct units/every but omits spoken time for every_two_weeks/every_three_days. GBNF incorrectly rewrote the elapsed-only unit rule to days/weeks while retaining its clockless structure. This is a Swift GBNF-construction defect permitting missing fields, surfaced by strict resolver rejection. Fix only branch selection and unit specialization in typed-v6; retain decoder/source/value checks. System prompt stays typed-v5.
- Spans-v5 timeouts at every_two_hours/every_three_days after only5/14 output tokens; saved partial JSON cannot be decoded and never reached grounding/resolution. The grammar has single exact grounded source candidates; outputs contain no semantic hallucination before timeout. Runtime recorded nativeStatus0, no memory warnings, automatic unload/no retry. Cold/warm and RSS samples are present. These data do NOT prove OOM, CPU contention, a grammar sampler bottleneck or a model reasoning loop. Preserve Spans-v5/runtime/60s deadline; disclose unresolved runtime cause and measure full regression rather than speculate or silently retry.

Third protocol wall686.29s (11m26), compared with337.02s second run. Increased load/generation time and2 timeouts prevent claiming faster inference. CPU-only Intel, fixed serial order; no iPhone prediction. Full201+extras6 expected roughly40–90min by scaling observed second/third throughput; no deadline/config increase.

## Next stage

New actual calls:67 original scenarios (49valid/18invalid) ×Flat-opt-v3,Typed-v6,Spans-v5=201; optimization-only two company-letter scenarios ×3 separately=6. Existing runner/one-shot launchd extended minimally, all contracts serial. New20-case held-out (12valid/8invalid) sealed before any output; not run and not used for fixes. No new optimization iteration or architecture rewrite.
