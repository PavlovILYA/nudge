# Optimization 1: actual native results

Source166250a;30 actual attempts,29 completed,1 Flat timeout with partial output retained.6 valid+4 invalid per contract. No wrong/unexpected acceptances. Original raw/requests/context/build provenance are retained under native/. This targeted subset is not full regression.

| Case | Flat baseline saved | Flat-opt1 | Typed v3 | Typed v4 | Spans v3 | Spans v4 |
|---|---|---|---|---|---|---|
| undated_shop | PASS | RUNTIME_FAILURE | PASS | PASS | PASS | PASS |
| relative_45 | PASS | PASS | WRONG_ACCEPTANCE | PASS | PASS | PASS |
| tomorrow_milk_late_clock | PASS | FALSE_REJECTION | WRONG_ACCEPTANCE | PASS | FALSE_REJECTION | PASS |
| heldout_v03 | WRONG_ACCEPTANCE | FALSE_REJECTION | WRONG_ACCEPTANCE | PASS | FALSE_REJECTION | PASS |
| heldout_v06 | PASS | PASS | WRONG_ACCEPTANCE | PASS | FALSE_REJECTION | PASS |
| heldout_v07 | FALSE_REJECTION | PASS | WRONG_ACCEPTANCE | PASS | FALSE_REJECTION | PASS |
| heldout_r01 | FALSE_REJECTION | SAFE_REJECTION | UNEXPECTED_SUCCESS | SAFE_REJECTION | SAFE_REJECTION | SAFE_REJECTION |
| heldout_r02 | FALSE_REJECTION | SAFE_REJECTION | UNEXPECTED_SUCCESS | SAFE_REJECTION | FALSE_REJECTION | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION | SAFE_REJECTION | UNEXPECTED_SUCCESS | SAFE_REJECTION | FALSE_REJECTION | SAFE_REJECTION |
| dst_missing_wall_clock | unavailable | SAFE_REJECTION | UNEXPECTED_SUCCESS | SAFE_REJECTION | SAFE_REJECTION | SAFE_REJECTION |

## Causes and field-level evidence

- Flat: new undated timeout came from an optional unbounded issues string; two valid tomorrow commands added an unrequested weekday and issues:[ambiguous]. These are prompt/model choices permitted by an excessively loose inherited grammar. Both preferences were optional despite being spoken. Source-action fix worked: compound-control raw title is now correct. Weekly/monthly positive controls pass. Invalid-source outputs still contain invented relative minutes or changed actions; source validation safely rejects them. Decoder/resolver did not produce unsafe accepted tasks.
- Typed:6PASS+4SAFE; title/date/clock/weekly/monthly/preference outputs are correct on valid cases. Raw invalid cases remain semantically wrong: impossible April date becomes today,24:10 becomes23:10, last-Friday becomes weekly Friday. Source validation prevents acceptance; generation must emit reject for known-invalid source facts instead of repaired parameters.
- Spans:6PASS+4SAFE. The assigned temporal/control fragments across this subset are inspected in raw JSON; source fragments, roles and preferences are correct. No failure observed. Iteration2 preserves extraction/grounding, shortens prompt and fixes shared action corruption found by deterministic tests; no architecture excluded.
- Shared Swift defect discovered outside the first native subset: action-final letter А was stripped as a conjunction, including undated tasks. Iteration2 restricts dangling-conjunction cleanup to punctuated control suffixes; new independent oracle cases cover this class. No test phrase lookup.

## Runner metadata defect

launchctl submit is documented to keep a failed program alive. The quality exit1 caused restarts after all three blocks completed. Existing stage directories prevented any repeated model calls, but runner-state.json was overwritten by a subsequent failed relaunch. Original raw30 attempts and final block progress are intact. The saved observed-relaunch-state.json is explicitly not the original run status. Old launchd job removed. Iteration2 uses RunAtLoad=true,KeepAlive=false plist, and runner refuses to overwrite an existing state. No historical raw record altered.

Iteration2 targets all3 Flat failures, Typed repaired-invalid fields, weekly/monthly regression controls and two new source-action cases. No native full51 Flat comparison claimed.
