# LLM Lab 2026-12-03T19-58-03Z-63A064B1

Contract: typed-v5. Fixed contexts; exact final draft comparison.

Correct: 10/10 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 7 |
| SAFE_REJECTION | 3 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 14998.1 ms; median: 15085.8 ms; p95 (nearest rank): 20585.8 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| action_preservation | 2 | 2 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_timed_preferences | 1 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |
| undated | 1 | 1 |
| word_order | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| tomorrow_milk_late_clock | PASS |
| heldout_v03 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |
| literal_company_letter | PASS |
| dated_company_letter | PASS |

## undated_shop: PASS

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
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Сходить в магазин"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2251B10D-56FB-4B7B-9AB5-D23C1C2EC8A1 status=success started=2026-12-03T19:58:03Z finished=2026-12-03T19:58:14Z
json_attempt_id=2251B10D-56FB-4B7B-9AB5-D23C1C2EC8A1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=11666.6 ms
load=615.7 ms prefill=6754.0 ms
first_token=7681.7 ms generation=3976.7 ms total_runtime=11578.7 ms
json_decode=3.4 ms validation=44.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=371 output_tokens=18
resident_mb=783 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T19:58:03Z rss_mb=13 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T19:58:04Z rss_mb=675 footprint_mb=102 available_mb=unavailable | after_context_ready@2026-12-03T19:58:04Z rss_mb=720 footprint_mb=147 available_mb=unavailable | before_prefill@2026-12-03T19:58:04Z rss_mb=721 footprint_mb=147 available_mb=unavailable | after_prefill@2026-12-03T19:58:10Z rss_mb=758 footprint_mb=185 available_mb=unavailable | generation_0@2026-12-03T19:58:10Z rss_mb=758 footprint_mb=185 available_mb=unavailable | after_generation@2026-12-03T19:58:14Z rss_mb=783 footprint_mb=193 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: PASS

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "10:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=82011E65-5507-4C8C-8A68-E11F21CAA968 status=success started=2026-12-03T19:58:14Z finished=2026-12-03T19:58:35Z
json_attempt_id=82011E65-5507-4C8C-8A68-E11F21CAA968 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=20705.3 ms
load=0.0 ms prefill=12574.4 ms
first_token=12719.8 ms generation=7968.9 ms total_runtime=20585.8 ms
json_decode=15.1 ms validation=80.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=36
resident_mb=782 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:58:14Z rss_mb=782 footprint_mb=193 available_mb=unavailable | after_context_ready@2026-12-03T19:58:14Z rss_mb=782 footprint_mb=193 available_mb=unavailable | before_prefill@2026-12-03T19:58:14Z rss_mb=782 footprint_mb=193 available_mb=unavailable | after_prefill@2026-12-03T19:58:27Z rss_mb=450 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T19:58:27Z rss_mb=450 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T19:58:35Z rss_mb=635 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: PASS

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
  "title" : "Отправить чертёж"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "16:25"
},"alarm": false,"calendar": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D4EE56B6-FC19-4DD6-AE23-186587E09B43 status=success started=2026-12-03T19:58:35Z finished=2026-12-03T19:58:50Z
json_attempt_id=D4EE56B6-FC19-4DD6-AE23-186587E09B43 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=15094.0 ms
load=0.0 ms prefill=6784.3 ms
first_token=6881.6 ms generation=8194.8 ms total_runtime=15022.5 ms
json_decode=0.4 ms validation=34.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=392 output_tokens=45
resident_mb=679 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:58:35Z rss_mb=637 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T19:58:35Z rss_mb=637 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T19:58:35Z rss_mb=649 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T19:58:42Z rss_mb=660 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T19:58:42Z rss_mb=660 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T19:58:50Z rss_mb=679 footprint_mb=197 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["thursday","saturday"],
"time": "19:15"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=968592C5-C987-4041-83C8-E140C31610BC status=success started=2026-12-03T19:58:50Z finished=2026-12-03T19:59:06Z
json_attempt_id=968592C5-C987-4041-83C8-E140C31610BC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=15624.3 ms
load=0.0 ms prefill=6516.2 ms
first_token=6658.5 ms generation=8940.7 ms total_runtime=15503.9 ms
json_decode=8.4 ms validation=87.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=42
resident_mb=680 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:58:50Z rss_mb=680 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T19:58:50Z rss_mb=680 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T19:58:50Z rss_mb=680 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T19:58:57Z rss_mb=670 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T19:58:57Z rss_mb=670 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T19:59:06Z rss_mb=670 footprint_mb=200 available_mb=unavailable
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
{
 "schedule": {
"type": "monthly",
"day": 17,
"every": 1
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=40306475-2045-403B-9BF4-E13AEB61DBDD status=success started=2026-12-03T19:59:06Z finished=2026-12-03T19:59:21Z
json_attempt_id=40306475-2045-403B-9BF4-E13AEB61DBDD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=15239.3 ms
load=0.0 ms prefill=7832.6 ms
first_token=7960.7 ms generation=7256.0 ms total_runtime=15149.1 ms
json_decode=0.4 ms validation=59.6 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=32
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:59:06Z rss_mb=671 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T19:59:06Z rss_mb=671 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T19:59:06Z rss_mb=672 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T19:59:14Z rss_mb=664 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T19:59:14Z rss_mb=664 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T19:59:21Z rss_mb=675 footprint_mb=200 available_mb=unavailable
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
{
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DA2D6381-467B-4EC2-9400-EAA44F9668F0 status=failed started=2026-12-03T19:59:21Z finished=2026-12-03T19:59:35Z
json_attempt_id=DA2D6381-467B-4EC2-9400-EAA44F9668F0 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=13453.4 ms
load=0.0 ms prefill=7536.0 ms
first_token=7658.7 ms generation=5830.6 ms total_runtime=13420.6 ms
json_decode=0.3 ms validation=9.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:59:21Z rss_mb=675 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T19:59:21Z rss_mb=675 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T19:59:21Z rss_mb=675 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T19:59:29Z rss_mb=657 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T19:59:29Z rss_mb=657 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T19:59:35Z rss_mb=675 footprint_mb=200 available_mb=unavailable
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
{
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E68D2D27-E494-4329-9E58-4CDC8AC7A47B status=failed started=2026-12-03T19:59:35Z finished=2026-12-03T19:59:48Z
json_attempt_id=E68D2D27-E494-4329-9E58-4CDC8AC7A47B json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=13494.8 ms
load=0.0 ms prefill=8227.5 ms
first_token=8324.2 ms generation=5206.0 ms total_runtime=13465.3 ms
json_decode=0.2 ms validation=7.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=25
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:59:35Z rss_mb=675 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T19:59:35Z rss_mb=675 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T19:59:35Z rss_mb=675 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T19:59:43Z rss_mb=640 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T19:59:43Z rss_mb=640 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T19:59:48Z rss_mb=674 footprint_mb=201 available_mb=unavailable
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
{
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=79B69F42-8423-447D-855D-185E7E95C8C9 status=failed started=2026-12-03T19:59:48Z finished=2026-12-03T20:00:04Z
json_attempt_id=79B69F42-8423-447D-855D-185E7E95C8C9 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=16144.4 ms
load=0.0 ms prefill=10203.5 ms
first_token=10486.6 ms generation=5751.6 ms total_runtime=16074.1 ms
json_decode=0.7 ms validation=17.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=25
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:59:48Z rss_mb=674 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T19:59:48Z rss_mb=674 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T19:59:48Z rss_mb=675 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T19:59:58Z rss_mb=607 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T19:59:58Z rss_mb=607 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T20:00:04Z rss_mb=659 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## literal_company_letter: PASS

Input: Позвонить в компанию А

Normalized: Позвонить в компанию А

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Позвонить в компанию А"
  },
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Позвонить в компанию А"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=67E8E26C-3BE0-424F-91A3-3E3012E7A048 status=success started=2026-12-03T20:00:04Z finished=2026-12-03T20:00:17Z
json_attempt_id=67E8E26C-3BE0-424F-91A3-3E3012E7A048 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=12726.4 ms
load=0.0 ms prefill=8469.5 ms
first_token=8630.9 ms generation=4075.2 ms total_runtime=12639.5 ms
json_decode=0.3 ms validation=58.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=18
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:00:04Z rss_mb=660 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T20:00:04Z rss_mb=660 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T20:00:04Z rss_mb=671 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T20:00:13Z rss_mb=654 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T20:00:13Z rss_mb=654 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T20:00:17Z rss_mb=672 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## dated_company_letter: PASS

Input: Завтра в 15:20 позвонить в компанию А без будильника

Normalized: Завтра в 15:20 позвонить в компанию А без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T12:20:00Z",
    "precision" : "time",
    "title" : "Позвонить в компанию А"
  },
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T12:20:00Z",
  "precision" : "time",
  "title" : "Позвонить в компанию А"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "15:20"
},"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3CF5BA58-0D33-41EE-9F86-B5C5A71AE9AB status=success started=2026-12-03T20:00:17Z finished=2026-12-03T20:00:34Z
json_attempt_id=3CF5BA58-0D33-41EE-9F86-B5C5A71AE9AB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=16629.9 ms
load=0.0 ms prefill=7792.7 ms
first_token=7900.5 ms generation=8728.3 ms total_runtime=16541.3 ms
json_decode=2.5 ms validation=62.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=388 output_tokens=40
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:00:17Z rss_mb=673 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T20:00:17Z rss_mb=673 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T20:00:17Z rss_mb=673 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T20:00:25Z rss_mb=644 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T20:00:25Z rss_mb=644 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T20:00:34Z rss_mb=672 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
