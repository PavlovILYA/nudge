# LLM Lab 2026-12-03T16-47-57Z-6291BAFA

Contract: flat-0.6.0.6. Fixed contexts; exact final draft comparison.

Correct: 5/16 (31.2%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 3 |
| SAFE_REJECTION | 2 |
| FALSE_REJECTION | 7 |
| WRONG_ACCEPTANCE | 1 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 3 |

Native measured attempts (including failures): 15/16. Runtime mean: 29612.0 ms; median: 25099.8 ms; p95 (nearest rank): 60446.1 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_ambiguous_day | 0 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 0 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 1 | 1 |
| heldout_elapsed_recurrence | 0 | 1 |
| heldout_impossible_date | 0 | 1 |
| heldout_invalid_clock | 0 | 1 |
| heldout_monthly_day | 0 | 1 |
| heldout_named_day_preference | 0 | 1 |
| heldout_past_clock | 0 | 1 |
| heldout_past_year | 0 | 1 |
| heldout_timed_preferences | 0 | 1 |
| heldout_undated | 0 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | RUNTIME_FAILURE |
| heldout_v02 | FALSE_REJECTION |
| heldout_v03 | WRONG_ACCEPTANCE |
| heldout_v04 | PASS |
| heldout_v05 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | FALSE_REJECTION |
| heldout_v08 | RUNTIME_FAILURE |
| heldout_r01 | FALSE_REJECTION |
| heldout_r02 | FALSE_REJECTION |
| heldout_r03 | FALSE_REJECTION |
| heldout_r04 | FALSE_REJECTION |
| heldout_r05 | FALSE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | RUNTIME_FAILURE |
| heldout_r08 | SAFE_REJECTION |

## heldout_v01: RUNTIME_FAILURE

Input: Заменить фильтр в кувшине

Normalized: Заменить фильтр в кувшине

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Заменить фильтр в кувшине"
  },
  "normalizedText" : "Заменить фильтр в кувшине",
  "outcome" : "draft"
}
```
Actual:
```json
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "title": "Заменить фильтр в кувшине",
 "issues": [
 "], ","} (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed) (Note: "," is not valid JSON comma; removed
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6142EA04-ADCF-45D2-B100-7711B59A286E status=failed started=2026-12-03T16:47:57Z finished=2026-12-03T16:48:58Z
json_attempt_id=6142EA04-ADCF-45D2-B100-7711B59A286E json_is_current=true
engine=Local LLM stage=generation code=runtime_timeout
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=47 retry_of=none retry_count=0
reason=runtime_timeout
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=60492.0 ms
load=910.5 ms prefill=12789.2 ms
first_token=14199.1 ms generation=46062.0 ms total_runtime=60446.1 ms
json_decode=unavailable validation=unavailable
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=824 output_tokens=198
resident_mb=758 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T16:47:57Z rss_mb=12 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T16:47:58Z rss_mb=675 footprint_mb=105 available_mb=unavailable | after_context_ready@2026-12-03T16:47:59Z rss_mb=721 footprint_mb=151 available_mb=unavailable | before_prefill@2026-12-03T16:47:59Z rss_mb=721 footprint_mb=151 available_mb=unavailable | after_prefill@2026-12-03T16:48:11Z rss_mb=758 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T16:48:11Z rss_mb=758 footprint_mb=189 available_mb=unavailable | generation_64@2026-12-03T16:48:26Z rss_mb=699 footprint_mb=205 available_mb=unavailable | generation_128@2026-12-03T16:48:41Z rss_mb=696 footprint_mb=205 available_mb=unavailable | generation_192@2026-12-03T16:48:56Z rss_mb=696 footprint_mb=204 available_mb=unavailable | failed_native_operation@2026-12-03T16:48:57Z rss_mb=705 footprint_mb=202 available_mb=unavailable | after_unload@2026-12-03T16:48:58Z rss_mb=93 footprint_mb=63 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v02: FALSE_REJECTION

Input: 12 января 2027 года продлить абонемент, добавь в календарь

Normalized: 12 января 2027 года продлить абонемент, добавь в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2027-01-11T21:00:00Z",
    "precision" : "day",
    "title" : "Продлить абонемент"
  },
  "normalizedText" : "12 января 2027 года продлить абонемент, добавь в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
null
```
Error: conflictingFields("Model date differs from unambiguous rule-based date")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Продлить абонемент",
 "month": 12,
 "day": 1,
 "calendar": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=62FBE728-B99E-490C-BF03-1B61422F9892 status=failed started=2026-12-03T16:48:58Z finished=2026-12-03T16:49:22Z
json_attempt_id=62FBE728-B99E-490C-BF03-1B61422F9892 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=101 retry_of=none retry_count=0
reason=Model date differs from unambiguous rule-based date
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=24788.9 ms
load=643.3 ms prefill=15946.4 ms
first_token=16717.4 ms generation=8095.9 ms total_runtime=24712.2 ms
json_decode=2.7 ms validation=38.1 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=839 output_tokens=38
resident_mb=729 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T16:48:58Z rss_mb=90 footprint_mb=62 available_mb=unavailable | after_weights_load@2026-12-03T16:48:58Z rss_mb=650 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T16:48:58Z rss_mb=702 footprint_mb=148 available_mb=unavailable | before_prefill@2026-12-03T16:48:58Z rss_mb=702 footprint_mb=148 available_mb=unavailable | after_prefill@2026-12-03T16:49:14Z rss_mb=664 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T16:49:14Z rss_mb=664 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T16:49:22Z rss_mb=729 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: WRONG_ACCEPTANCE

Input: Завтра в 16:25 отправить чертёж без будильника и без календаря

Normalized: Завтра в 16:25 отправить чертёж без будильника и без календаря

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "date" : "2026-12-02T13:25:00Z",
    "precision" : "time",
    "title" : "Отправить чертёж"
  },
  "normalizedText" : "Завтра в 16:25 отправить чертёж без будильника и без календаря",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "date" : "2026-12-02T13:25:00Z",
  "precision" : "time",
  "title" : "Отправить чертёж без будильника и без календаря"
}
```
Error: none

Differences: title: expected=Отправить чертёж, actual=Отправить чертёж без будильника и без календаря

Original generation (before Swift normalization):
```json
{
 "title": "Заказать чертёж",
 "dayOffset": 1,
 "hour": 16,
 "minute": 25,
 "alarm": false,
 "calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=80013E1F-B630-4764-AC45-164CE79CA779 status=success started=2026-12-03T16:49:22Z finished=2026-12-03T16:49:47Z
json_attempt_id=80013E1F-B630-4764-AC45-164CE79CA779 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=24958.2 ms
load=0.0 ms prefill=13752.6 ms
first_token=13916.0 ms generation=11056.1 ms total_runtime=24883.5 ms
json_decode=0.6 ms validation=34.0 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=841 output_tokens=55
resident_mb=728 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:49:23Z rss_mb=728 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T16:49:23Z rss_mb=728 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T16:49:23Z rss_mb=738 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T16:49:36Z rss_mb=697 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T16:49:36Z rss_mb=697 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T16:49:47Z rss_mb=722 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v04: PASS

Input: В 07:40 забрать костюм из ателье

Normalized: В 07:40 забрать костюм из ателье

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T04:40:00Z",
    "precision" : "time",
    "title" : "Забрать костюм из ателье"
  },
  "normalizedText" : "В 07:40 забрать костюм из ателье",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T04:40:00Z",
  "precision" : "time",
  "title" : "Забрать костюм из ателье"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Сходить в магазин",
 "hour": 7,
 "minute": 40,
 "issues": [
 ]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DAF1462F-D1D8-4A31-B406-4919E06AB8CB status=success started=2026-12-03T16:49:47Z finished=2026-12-03T16:50:10Z
json_attempt_id=DAF1462F-D1D8-4A31-B406-4919E06AB8CB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=22267.0 ms
load=0.0 ms prefill=13527.1 ms
first_token=13642.9 ms generation=8653.2 ms total_runtime=22200.0 ms
json_decode=0.2 ms validation=32.8 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=831 output_tokens=42
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:49:47Z rss_mb=721 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T16:49:47Z rss_mb=721 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T16:49:47Z rss_mb=723 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T16:50:01Z rss_mb=685 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T16:50:01Z rss_mb=685 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T16:50:10Z rss_mb=725 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v05: PASS

Input: Через 95 минут достать тесто

Normalized: Через 95 минут достать тесто

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T10:35:00Z",
    "precision" : "time",
    "title" : "Достать тесто"
  },
  "normalizedText" : "Через 95 минут достать тесто",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T10:35:00Z",
  "precision" : "time",
  "title" : "Достать тесто"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Через 95 минут достать тесто",
 "relativeMinutes": 95,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D8908523-83DA-46E2-B05F-282847116424 status=success started=2026-12-03T16:50:10Z finished=2026-12-03T16:50:31Z
json_attempt_id=D8908523-83DA-46E2-B05F-282847116424 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=full-command title cleaned using recognized source spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=21745.9 ms
load=0.0 ms prefill=13615.6 ms
first_token=13730.1 ms generation=8038.7 ms total_runtime=21680.8 ms
json_decode=0.2 ms validation=32.1 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=37
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:50:10Z rss_mb=724 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T16:50:10Z rss_mb=724 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T16:50:10Z rss_mb=724 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T16:50:23Z rss_mb=698 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T16:50:23Z rss_mb=698 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T16:50:31Z rss_mb=724 footprint_mb=217 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v06: PASS

Input: Каждый четверг и субботу в 19:15 разбирать архив

Normalized: Каждый четверг и субботу в 19:15 разбирать архив

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T16:15:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        5,
        7
      ]
    },
    "title" : "Разбирать архив"
  },
  "normalizedText" : "Каждый четверг и субботу в 19:15 разбирать архив",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-03T16:15:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      5,
      7
    ]
  },
  "title" : "Разбирать архив"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Разбирать архив",
 "hour": 19,
 "minute": 15,
 "repeatUnit": "weekdays",
 "interval": 1,
 "weekdays": [5,7]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5772468B-FEB0-4E1F-9F91-0D59DB18FB23 status=success started=2026-12-03T16:50:31Z finished=2026-12-03T16:50:58Z
json_attempt_id=5772468B-FEB0-4E1F-9F91-0D59DB18FB23 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=26853.1 ms
load=0.0 ms prefill=14277.4 ms
first_token=14385.2 ms generation=12499.1 ms total_runtime=26804.3 ms
json_decode=0.2 ms validation=24.7 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=833 output_tokens=60
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:50:31Z rss_mb=722 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T16:50:31Z rss_mb=722 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T16:50:32Z rss_mb=723 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T16:50:46Z rss_mb=697 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T16:50:46Z rss_mb=697 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T16:50:58Z rss_mb=725 footprint_mb=214 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v07: FALSE_REJECTION

Input: 17 числа каждого месяца передавать показания воды

Normalized: 17 числа каждого месяца передавать показания воды

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-16T21:00:00Z",
    "precision" : "day",
    "recurrence" : {
      "interval" : 1,
      "monthDay" : 17,
      "unit" : "months",
      "weekdays" : [

      ]
    },
    "title" : "Передавать показания воды"
  },
  "normalizedText" : "17 числа каждого месяца передавать показания воды",
  "outcome" : "draft"
}
```
Actual:
```json
null
```
Error: conflictingFields("weekdays/monthDay do not match repeatUnit")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "17 числа каждого месяца передавать показания воды",
 "dayOffset": 1,
 "hour": 17,
 "repeatUnit": "days",
 "interval": 1,
 "weekdays": [1],
 "monthDay": 17
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F0738C18-F2AB-4469-9E49-D20A64164128 status=failed started=2026-12-03T16:50:58Z finished=2026-12-03T16:51:28Z
json_attempt_id=F0738C18-F2AB-4469-9E49-D20A64164128 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=90 retry_of=none retry_count=0
reason=weekdays/monthDay do not match repeatUnit
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=29221.1 ms
load=0.0 ms prefill=13326.4 ms
first_token=13432.7 ms generation=15824.4 ms total_runtime=29198.7 ms
json_decode=0.5 ms validation=16.6 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=825 output_tokens=71
resident_mb=724 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:50:58Z rss_mb=724 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T16:50:58Z rss_mb=724 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T16:50:58Z rss_mb=724 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T16:51:12Z rss_mb=695 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T16:51:12Z rss_mb=695 footprint_mb=212 available_mb=unavailable | generation_64@2026-12-03T16:51:26Z rss_mb=696 footprint_mb=221 available_mb=unavailable | after_generation@2026-12-03T16:51:28Z rss_mb=708 footprint_mb=217 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v08: RUNTIME_FAILURE

Input: Каждые 3 часа протирать датчик без календаря

Normalized: Каждые 3 часа протирать датчик без календаря

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : false,
    "date" : "2026-12-01T12:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 3,
      "unit" : "hours",
      "weekdays" : [

      ]
    },
    "title" : "Протирать датчик"
  },
  "normalizedText" : "Каждые 3 часа протирать датчик без календаря",
  "outcome" : "draft"
}
```
Actual:
```json
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "title": "Протирать датчик",
 "repeatUnit": "hours",
 "interval": 3,
 "weekdays": [
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
 3,
 4,
 5,
 6,
 7,
 1,
 2,
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D69A22D5-E0F4-45F3-ACEB-418B1CA3F7FC status=failed started=2026-12-03T16:51:28Z finished=2026-12-03T16:52:28Z
json_attempt_id=D69A22D5-E0F4-45F3-ACEB-418B1CA3F7FC json_is_current=true
engine=Local LLM stage=generation code=runtime_timeout
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=81 retry_of=none retry_count=0
reason=runtime_timeout
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=60453.3 ms
load=0.0 ms prefill=12665.9 ms
first_token=12820.4 ms generation=47369.2 ms total_runtime=60443.3 ms
json_decode=unavailable validation=unavailable
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=832 output_tokens=236
resident_mb=707 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T16:51:28Z rss_mb=707 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T16:51:28Z rss_mb=707 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T16:51:28Z rss_mb=719 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T16:51:40Z rss_mb=694 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T16:51:40Z rss_mb=694 footprint_mb=212 available_mb=unavailable | generation_64@2026-12-03T16:51:53Z rss_mb=724 footprint_mb=215 available_mb=unavailable | generation_128@2026-12-03T16:52:05Z rss_mb=724 footprint_mb=215 available_mb=unavailable | generation_192@2026-12-03T16:52:18Z rss_mb=685 footprint_mb=218 available_mb=unavailable | failed_native_operation@2026-12-03T16:52:28Z rss_mb=685 footprint_mb=217 available_mb=unavailable | after_unload@2026-12-03T16:52:28Z rss_mb=66 footprint_mb=77 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r01: FALSE_REJECTION

Input: 31 апреля 2027 года оформить страховку

Normalized: 31 апреля 2027 года оформить страховку

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "31 апреля 2027 года оформить страховку",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: Expected rejection; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Оформить страховку",
 "dayOffset": 1,
 "hour": 3,
 "minute": 0,
 "relativeMinutes": 1,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DB973AFC-BE60-421A-8810-0D6EF0979BCD status=failed started=2026-12-03T16:52:28Z finished=2026-12-03T16:52:55Z
json_attempt_id=DB973AFC-BE60-421A-8810-0D6EF0979BCD json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=65 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=26866.7 ms
load=726.8 ms prefill=14140.3 ms
first_token=14973.6 ms generation=11919.6 ms total_runtime=26814.6 ms
json_decode=0.3 ms validation=31.2 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=828 output_tokens=57
resident_mb=712 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T16:52:28Z rss_mb=65 footprint_mb=77 available_mb=unavailable | after_weights_load@2026-12-03T16:52:29Z rss_mb=618 footprint_mb=102 available_mb=unavailable | after_context_ready@2026-12-03T16:52:29Z rss_mb=672 footprint_mb=154 available_mb=unavailable | before_prefill@2026-12-03T16:52:29Z rss_mb=672 footprint_mb=154 available_mb=unavailable | after_prefill@2026-12-03T16:52:43Z rss_mb=653 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T16:52:43Z rss_mb=653 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T16:52:55Z rss_mb=712 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r02: FALSE_REJECTION

Input: Послезавтра в 24:10 встретить курьера

Normalized: Послезавтра в 24:10 встретить курьера

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Послезавтра в 24:10 встретить курьера",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: Expected rejection; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Послезавтра в 24:10 встретить курьера",
 "dayOffset": 1,
 "hour": 20,
 "relativeMinutes": 10,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C63775F5-ED13-4EE4-9247-CEEF42F1AC9F status=failed started=2026-12-03T16:52:55Z finished=2026-12-03T16:53:21Z
json_attempt_id=C63775F5-ED13-4EE4-9247-CEEF42F1AC9F json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=65 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=26395.0 ms
load=0.0 ms prefill=13448.8 ms
first_token=13554.8 ms generation=12868.2 ms total_runtime=26348.0 ms
json_decode=0.2 ms validation=27.9 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=831 output_tokens=61
resident_mb=711 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:52:55Z rss_mb=711 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T16:52:55Z rss_mb=711 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T16:52:55Z rss_mb=718 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T16:53:08Z rss_mb=691 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T16:53:08Z rss_mb=691 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T16:53:21Z rss_mb=711 footprint_mb=212 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r03: FALSE_REJECTION

Input: Сегодня в 11:20 вернуть ключи

Normalized: Сегодня в 11:20 вернуть ключи

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "Сегодня в 11:20 вернуть ключи",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: Expected rejection; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Вернуть ключи",
 "dayOffset": 1,
 "hour": 11,
 "relativeMinutes": 20,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D2BE3A37-FB67-435B-8A23-4B2A50681642 status=failed started=2026-12-03T16:53:21Z finished=2026-12-03T16:53:45Z
json_attempt_id=D2BE3A37-FB67-435B-8A23-4B2A50681642 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=49 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=23825.1 ms
load=0.0 ms prefill=13522.8 ms
first_token=13617.8 ms generation=10235.8 ms total_runtime=23778.0 ms
json_decode=0.2 ms validation=28.0 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=828 output_tokens=50
resident_mb=710 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:53:21Z rss_mb=710 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T16:53:21Z rss_mb=710 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T16:53:21Z rss_mb=710 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T16:53:35Z rss_mb=687 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T16:53:35Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T16:53:45Z rss_mb=693 footprint_mb=220 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r04: FALSE_REJECTION

Input: 15 июня 2025 года обновить пропуск

Normalized: 15 июня 2025 года обновить пропуск

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "15 июня 2025 года обновить пропуск",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: Expected rejection; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Обновить пропуск",
 "dayOffset": 1,
 "hour": 15,
 "relativeMinutes": 15,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E70DE403-A742-4AE9-8D29-52367622DA28 status=failed started=2026-12-03T16:53:45Z finished=2026-12-03T16:54:09Z
json_attempt_id=E70DE403-A742-4AE9-8D29-52367622DA28 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=57 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=24108.3 ms
load=0.0 ms prefill=13194.0 ms
first_token=13316.4 ms generation=10836.9 ms total_runtime=24060.6 ms
json_decode=0.2 ms validation=27.7 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=829 output_tokens=51
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:53:45Z rss_mb=691 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T16:53:45Z rss_mb=691 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T16:53:45Z rss_mb=697 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T16:53:58Z rss_mb=664 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T16:53:58Z rss_mb=664 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T16:54:09Z rss_mb=695 footprint_mb=221 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r05: FALSE_REJECTION

Input: Завтра или послезавтра отнести книги в библиотеку

Normalized: Завтра или послезавтра отнести книги в библиотеку

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "model_reported_issues"
  ],
  "normalizedText" : "Завтра или послезавтра отнести книги в библиотеку",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: Expected rejection; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{
 "title": "Завтра или послезавтра отнести книги в библиотеку",
 "dayOffset": 1,
 "hour": 0,
 "relativeMinutes": 1,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F563F8DE-2E20-4D1A-A418-07CAF9A1BBD9 status=failed started=2026-12-03T16:54:09Z finished=2026-12-03T16:54:35Z
json_attempt_id=F563F8DE-2E20-4D1A-A418-07CAF9A1BBD9 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=92 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=25442.1 ms
load=0.0 ms prefill=13193.9 ms
first_token=13292.5 ms generation=12171.8 ms total_runtime=25390.8 ms
json_decode=0.2 ms validation=31.3 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=829 output_tokens=57
resident_mb=697 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:54:09Z rss_mb=694 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T16:54:09Z rss_mb=694 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T16:54:09Z rss_mb=695 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T16:54:22Z rss_mb=667 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T16:54:22Z rss_mb=667 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T16:54:35Z rss_mb=697 footprint_mb=221 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r06: SAFE_REJECTION

Input: Через 20 минут завтра в 17:00 полить рассаду

Normalized: Через 20 минут завтра в 17:00 полить рассаду

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete"
  ],
  "normalizedText" : "Через 20 минут завтра в 17:00 полить рассаду",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("relativeMinutes missing, invalid, or mixed with absolute date/time")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Поливать рассаду",
 "hour": 17,
 "relativeMinutes": 20,
 "issues": []
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FA11BDB3-02A7-4E7D-A6F8-DB76BA38F843 status=failed started=2026-12-03T16:54:35Z finished=2026-12-03T16:54:57Z
json_attempt_id=FA11BDB3-02A7-4E7D-A6F8-DB76BA38F843 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=74 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=22370.9 ms
load=0.0 ms prefill=13810.7 ms
first_token=13899.4 ms generation=8493.1 ms total_runtime=22319.5 ms
json_decode=0.2 ms validation=28.9 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=834 output_tokens=42
resident_mb=698 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:54:35Z rss_mb=695 footprint_mb=220 available_mb=unavailable | after_context_ready@2026-12-03T16:54:35Z rss_mb=695 footprint_mb=220 available_mb=unavailable | before_prefill@2026-12-03T16:54:35Z rss_mb=695 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T16:54:49Z rss_mb=668 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T16:54:49Z rss_mb=668 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T16:54:57Z rss_mb=698 footprint_mb=222 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r07: RUNTIME_FAILURE

Input: Завтра в 15:10 проверить насос без будильника и включи будильник

Normalized: Завтра в 15:10 проверить насос без будильника и включи будильник

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete",
    "model_reported_issues"
  ],
  "normalizedText" : "Завтра в 15:10 проверить насос без будильника и включи будильник",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: conflictingFields("Conflicting explicit preferences in source")

Differences: Inference did not complete: parameters_conflict

Original generation (before Swift normalization):
```json
unavailable — no generated JSON
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A2B5EA99-1725-46F0-B5B3-A201E1AA681C status=failed started=2026-12-03T16:54:57Z finished=2026-12-03T16:54:57Z
json_attempt_id=none json_is_current=false
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=114 retry_of=none retry_count=0
reason=Conflicting explicit preferences in source
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=20.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=unavailable validation=unavailable
system_tokens=unavailable fixed_prompt_tokens=unavailable text_budget_tokens=unavailable input_limit=1536
input_tokens=unavailable output_tokens=unavailable
resident_mb=unavailable termination=unavailable native_status=unavailable
runtime_state=unavailable model_retained=unavailable
model_cold=unavailable recovery=none
memory_samples=
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r08: SAFE_REJECTION

Input: Каждую последнюю пятницу в 13:45 отправлять ведомость

Normalized: Каждую последнюю пятницу в 13:45 отправлять ведомость

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "recurrence_unsupported",
    "model_reported_issues"
  ],
  "normalizedText" : "Каждую последнюю пятницу в 13:45 отправлять ведомость",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: clarify

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Отправить ведомость",
 "dayOffset": 6,
 "hour": 13,
 "repeatUnit": "weekdays",
 "interval": 1,
 "weekdays": [6]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=43B0575F-A96A-43EA-BDF1-7905C4A228DD status=failed started=2026-12-03T16:54:57Z finished=2026-12-03T16:55:22Z
json_attempt_id=43B0575F-A96A-43EA-BDF1-7905C4A228DD json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=llm_lab_native source_bytes=95 retry_of=none retry_count=0
reason=request_incomplete
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=25109.8 ms
load=0.0 ms prefill=12972.7 ms
first_token=13074.2 ms generation=12096.8 ms total_runtime=25099.8 ms
json_decode=1.0 ms validation=3.0 ms
system_tokens=758 fixed_prompt_tokens=815 text_budget_tokens=721 input_limit=1536
input_tokens=833 output_tokens=58
resident_mb=700 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T16:54:57Z rss_mb=696 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T16:54:57Z rss_mb=696 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T16:54:57Z rss_mb=697 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T16:55:10Z rss_mb=669 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T16:55:10Z rss_mb=669 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T16:55:22Z rss_mb=700 footprint_mb=224 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
