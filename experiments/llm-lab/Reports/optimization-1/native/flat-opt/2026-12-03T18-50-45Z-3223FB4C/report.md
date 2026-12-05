# LLM Lab 2026-12-03T18-50-45Z-3223FB4C

Contract: flat-opt-v1. Fixed contexts; exact final draft comparison.

Correct: 7/10 (70.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 3 |
| SAFE_REJECTION | 4 |
| FALSE_REJECTION | 2 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 1 |

Native measured attempts (including failures): 10/10. Runtime mean: 17132.3 ms; median: 11088.5 ms; p95 (nearest rank): 60633.6 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_timed_preferences | 0 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |
| relative | 1 | 1 |
| timezone | 1 | 1 |
| undated | 0 | 1 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | RUNTIME_FAILURE |
| relative_45 | PASS |
| tomorrow_milk_late_clock | FALSE_REJECTION |
| heldout_v03 | FALSE_REJECTION |
| heldout_v06 | PASS |
| heldout_v07 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |
| dst_missing_wall_clock | SAFE_REJECTION |

## undated_shop: RUNTIME_FAILURE

Input: Сходить в магазин

Normalized: Сходить в магазин

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Сходить в магазин"
  },
  "normalizedText" : "Сходить в магазин",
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
{"title":"Сходить в магазин","issues":[
 "]} (ambiguous) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12-01) (date: 2026-12
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3C5A97B5-CE46-412B-865F-86D2869A4674 status=failed started=2026-12-03T18:50:45Z finished=2026-12-03T18:51:46Z
json_attempt_id=3C5A97B5-CE46-412B-865F-86D2869A4674 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=60750.5 ms
load=660.4 ms prefill=11149.7 ms
first_token=12354.8 ms generation=47823.9 ms total_runtime=60633.6 ms
json_decode=unavailable validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=376 output_tokens=165
resident_mb=722 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T18:50:46Z rss_mb=14 footprint_mb=9 available_mb=unavailable | after_weights_load@2026-12-03T18:50:47Z rss_mb=676 footprint_mb=94 available_mb=unavailable | after_context_ready@2026-12-03T18:50:47Z rss_mb=722 footprint_mb=139 available_mb=unavailable | before_prefill@2026-12-03T18:50:47Z rss_mb=722 footprint_mb=139 available_mb=unavailable | after_prefill@2026-12-03T18:50:58Z rss_mb=599 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T18:50:58Z rss_mb=599 footprint_mb=187 available_mb=unavailable | generation_64@2026-12-03T18:51:13Z rss_mb=639 footprint_mb=198 available_mb=unavailable | generation_128@2026-12-03T18:51:35Z rss_mb=600 footprint_mb=199 available_mb=unavailable | failed_native_operation@2026-12-03T18:51:46Z rss_mb=621 footprint_mb=193 available_mb=unavailable | after_unload@2026-12-03T18:51:46Z rss_mb=73 footprint_mb=59 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: PASS

Input: Через 45 минут проверить духовку

Normalized: Через 45 минут проверить духовку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:45:00Z",
    "precision" : "time",
    "title" : "Проверить духовку"
  },
  "normalizedText" : "Через 45 минут проверить духовку",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T09:45:00Z",
  "precision" : "time",
  "title" : "Проверить духовку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить духовку","relativeMinutes":45}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=23F2DD66-258E-483C-A222-170B48374D1D status=success started=2026-12-03T18:51:46Z finished=2026-12-03T18:51:58Z
json_attempt_id=23F2DD66-258E-483C-A222-170B48374D1D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=11443.1 ms
load=906.3 ms prefill=7216.9 ms
first_token=8258.9 ms generation=3092.7 ms total_runtime=11257.0 ms
json_decode=2.8 ms validation=99.3 ms
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=381 output_tokens=14
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T18:51:46Z rss_mb=75 footprint_mb=59 available_mb=unavailable | after_weights_load@2026-12-03T18:51:47Z rss_mb=606 footprint_mb=85 available_mb=unavailable | after_context_ready@2026-12-03T18:51:47Z rss_mb=642 footprint_mb=136 available_mb=unavailable | before_prefill@2026-12-03T18:51:47Z rss_mb=642 footprint_mb=137 available_mb=unavailable | after_prefill@2026-12-03T18:51:54Z rss_mb=668 footprint_mb=178 available_mb=unavailable | generation_0@2026-12-03T18:51:54Z rss_mb=668 footprint_mb=178 available_mb=unavailable | after_generation@2026-12-03T18:51:58Z rss_mb=721 footprint_mb=182 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: FALSE_REJECTION

Input: Напомни мне завтра купить молока в 10 утра

Normalized: Напомни мне завтра купить молока в 10 утра

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить молока"
  },
  "normalizedText" : "Напомни мне завтра купить молока в 10 утра",
  "outcome" : "draft"
}
```
Actual:
```json
null
```
Error: modelIssues(["ambiguous"])

Differences: Expected draft; rejected with model_reported_issues

Original generation (before Swift normalization):
```json
{"title":"Купить молока","dayOffset":1,"weekday":1,"hour":10,"minute":0,"issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=87B5F2FD-648F-4630-AD8E-0D2472058354 status=failed started=2026-12-03T18:51:58Z finished=2026-12-03T18:52:12Z
json_attempt_id=87B5F2FD-648F-4630-AD8E-0D2472058354 json_is_current=true
engine=Local LLM stage=semanticValidation code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=14227.4 ms
load=0.0 ms prefill=7348.8 ms
first_token=7457.9 ms generation=6682.8 ms total_runtime=14057.6 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=384 output_tokens=31
resident_mb=728 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:51:58Z rss_mb=722 footprint_mb=183 available_mb=unavailable | after_context_ready@2026-12-03T18:51:58Z rss_mb=722 footprint_mb=183 available_mb=unavailable | before_prefill@2026-12-03T18:51:58Z rss_mb=723 footprint_mb=183 available_mb=unavailable | after_prefill@2026-12-03T18:52:05Z rss_mb=705 footprint_mb=180 available_mb=unavailable | generation_0@2026-12-03T18:52:05Z rss_mb=705 footprint_mb=180 available_mb=unavailable | after_generation@2026-12-03T18:52:12Z rss_mb=728 footprint_mb=184 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: FALSE_REJECTION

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
null
```
Error: modelIssues(["ambiguous"])

Differences: Expected draft; rejected with model_reported_issues

Original generation (before Swift normalization):
```json
{"title":"Отправить чертёж","weekday":1,"hour":16,"minute":25,"calendar":false,"issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=220FAEEB-272C-4EA0-8275-B4A2C5424D03 status=failed started=2026-12-03T18:52:12Z finished=2026-12-03T18:52:29Z
json_attempt_id=220FAEEB-272C-4EA0-8275-B4A2C5424D03 json_is_current=true
engine=Local LLM stage=semanticValidation code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=16896.1 ms
load=0.0 ms prefill=8672.6 ms
first_token=8782.2 ms generation=8036.4 ms total_runtime=16723.4 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=397 output_tokens=36
resident_mb=727 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:52:12Z rss_mb=727 footprint_mb=183 available_mb=unavailable | after_context_ready@2026-12-03T18:52:12Z rss_mb=727 footprint_mb=183 available_mb=unavailable | before_prefill@2026-12-03T18:52:12Z rss_mb=727 footprint_mb=183 available_mb=unavailable | after_prefill@2026-12-03T18:52:21Z rss_mb=691 footprint_mb=184 available_mb=unavailable | generation_0@2026-12-03T18:52:21Z rss_mb=691 footprint_mb=184 available_mb=unavailable | after_generation@2026-12-03T18:52:29Z rss_mb=726 footprint_mb=188 available_mb=unavailable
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
{"title":"Разбирать архив","hour":19,"minute":15,"weekdays":[5,7],"issues":[]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=29226BA1-4235-44E5-8FEB-084636C660DB status=success started=2026-12-03T18:52:29Z finished=2026-12-03T18:52:49Z
json_attempt_id=29226BA1-4235-44E5-8FEB-084636C660DB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=20546.1 ms
load=0.0 ms prefill=7543.6 ms
first_token=7625.8 ms generation=12780.0 ms total_runtime=20354.6 ms
json_decode=12.2 ms validation=77.2 ms
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=389 output_tokens=31
resident_mb=726 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:52:29Z rss_mb=726 footprint_mb=188 available_mb=unavailable | after_context_ready@2026-12-03T18:52:29Z rss_mb=726 footprint_mb=188 available_mb=unavailable | before_prefill@2026-12-03T18:52:29Z rss_mb=726 footprint_mb=188 available_mb=unavailable | after_prefill@2026-12-03T18:52:36Z rss_mb=712 footprint_mb=186 available_mb=unavailable | generation_0@2026-12-03T18:52:36Z rss_mb=712 footprint_mb=186 available_mb=unavailable | after_generation@2026-12-03T18:52:49Z rss_mb=621 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v07: PASS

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
{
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
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Передавать показания воды","repeatUnit":"months","interval":1,"monthDay":17}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B5329F8D-48F7-44AD-84A9-196EFA0CD61F status=success started=2026-12-03T18:52:49Z finished=2026-12-03T18:53:00Z
json_attempt_id=B5329F8D-48F7-44AD-84A9-196EFA0CD61F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=11000.1 ms
load=0.0 ms prefill=7280.9 ms
first_token=7394.6 ms generation=3575.9 ms total_runtime=10920.0 ms
json_decode=0.3 ms validation=39.9 ms
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=381 output_tokens=24
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:52:49Z rss_mb=624 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T18:52:49Z rss_mb=624 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T18:52:50Z rss_mb=635 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T18:52:57Z rss_mb=662 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T18:52:57Z rss_mb=662 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T18:53:00Z rss_mb=673 footprint_mb=206 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r01: SAFE_REJECTION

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
Error: ContractError(code: "date_invalid", detail: "Impossible calendar date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Оформить страховку","relativeMinutes":15,"issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1674DA3F-7225-4C57-B426-8A23ADF9B53D status=failed started=2026-12-03T18:53:00Z finished=2026-12-03T18:53:09Z
json_attempt_id=1674DA3F-7225-4C57-B426-8A23ADF9B53D json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=9015.6 ms
load=0.0 ms prefill=5644.4 ms
first_token=5729.5 ms generation=3283.8 ms total_runtime=8965.5 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=384 output_tokens=22
resident_mb=678 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:53:00Z rss_mb=673 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T18:53:00Z rss_mb=673 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T18:53:00Z rss_mb=673 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T18:53:06Z rss_mb=663 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T18:53:06Z rss_mb=663 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T18:53:09Z rss_mb=678 footprint_mb=207 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r02: SAFE_REJECTION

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
Error: ContractError(code: "date_invalid", detail: "Invalid clock")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Встретить курьера","relativeMinutes":45,"issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4A14D78C-205A-4EBF-9C45-BFE4ACF11C7E status=failed started=2026-12-03T18:53:09Z finished=2026-12-03T18:53:19Z
json_attempt_id=4A14D78C-205A-4EBF-9C45-BFE4ACF11C7E json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=9563.9 ms
load=0.0 ms prefill=5914.9 ms
first_token=5988.8 ms generation=3579.3 ms total_runtime=9516.0 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=387 output_tokens=23
resident_mb=679 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:53:09Z rss_mb=678 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T18:53:09Z rss_mb=678 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T18:53:09Z rss_mb=678 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T18:53:15Z rss_mb=664 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T18:53:15Z rss_mb=664 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T18:53:19Z rss_mb=679 footprint_mb=207 available_mb=unavailable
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
Error: ContractError(code: "recurrence_unsupported", detail: "Ordinal weekday recurrence")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Передавать ведомость","repeatUnit":"days","interval":1,"monthDay":13}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CC8228D8-3ABB-4D78-B4B9-C1E08C9CCBD0 status=failed started=2026-12-03T18:53:19Z finished=2026-12-03T18:53:29Z
json_attempt_id=CC8228D8-3ABB-4D78-B4B9-C1E08C9CCBD0 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=10075.0 ms
load=0.0 ms prefill=5939.4 ms
first_token=6025.8 ms generation=4062.0 ms total_runtime=10038.9 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=371 text_budget_tokens=1165 input_limit=1536
input_tokens=389 output_tokens=24
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:53:19Z rss_mb=679 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T18:53:19Z rss_mb=679 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T18:53:19Z rss_mb=679 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T18:53:25Z rss_mb=665 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T18:53:25Z rss_mb=665 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T18:53:29Z rss_mb=687 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## dst_missing_wall_clock: SAFE_REJECTION

Input: 14 марта 2027 года в 02:30 купить хлеб

Normalized: 14 марта 2027 года в 02:30 купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "14 марта 2027 года в 02:30 купить хлеб",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Missing or ambiguous wall clock")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить хлеб","relativeMinutes":15,"issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=408B8E14-E77A-48DF-B08B-6508EC5B8563 status=failed started=2026-12-03T18:53:29Z finished=2026-12-03T18:53:38Z
json_attempt_id=408B8E14-E77A-48DF-B08B-6508EC5B8563 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v1 grammar_profile=flat-opt-v1 sampler=greedy
request_total=8913.9 ms
load=0.0 ms prefill=5960.6 ms
first_token=6028.9 ms generation=2878.7 ms total_runtime=8857.0 ms
json_decode=0.3 ms validation=unavailable
system_tokens=314 fixed_prompt_tokens=372 text_budget_tokens=1164 input_limit=1536
input_tokens=391 output_tokens=19
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:53:29Z rss_mb=686 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T18:53:29Z rss_mb=686 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T18:53:29Z rss_mb=686 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T18:53:35Z rss_mb=660 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T18:53:35Z rss_mb=660 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T18:53:38Z rss_mb=681 footprint_mb=210 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
