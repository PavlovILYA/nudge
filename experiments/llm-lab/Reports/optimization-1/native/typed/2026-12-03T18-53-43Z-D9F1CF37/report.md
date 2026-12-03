# LLM Lab 2026-12-03T18-53-43Z-D9F1CF37

Contract: typed-v4. Fixed contexts; exact final draft comparison.

Correct: 10/10 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 4 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 12182.9 ms; median: 12121.3 ms; p95 (nearest rank): 15998.3 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_timed_preferences | 1 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |
| relative | 1 | 1 |
| timezone | 1 | 1 |
| undated | 1 | 1 |
| word_order | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| relative_45 | PASS |
| tomorrow_milk_late_clock | PASS |
| heldout_v03 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |
| dst_missing_wall_clock | SAFE_REJECTION |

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
attempt_id=29EE5A3F-08B5-4366-B95A-A11E3EB731D9 status=success started=2026-12-03T18:53:43Z finished=2026-12-03T18:53:53Z
json_attempt_id=29EE5A3F-08B5-4366-B95A-A11E3EB731D9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=9942.9 ms
load=702.4 ms prefill=5834.2 ms
first_token=7079.8 ms generation=2836.5 ms total_runtime=9851.4 ms
json_decode=0.5 ms validation=35.9 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=355 output_tokens=18
resident_mb=793 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T18:53:43Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T18:53:44Z rss_mb=673 footprint_mb=100 available_mb=unavailable | after_context_ready@2026-12-03T18:53:44Z rss_mb=718 footprint_mb=145 available_mb=unavailable | before_prefill@2026-12-03T18:53:45Z rss_mb=718 footprint_mb=145 available_mb=unavailable | after_prefill@2026-12-03T18:53:50Z rss_mb=755 footprint_mb=183 available_mb=unavailable | generation_0@2026-12-03T18:53:50Z rss_mb=755 footprint_mb=183 available_mb=unavailable | after_generation@2026-12-03T18:53:53Z rss_mb=793 footprint_mb=189 available_mb=unavailable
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
{
 "schedule": {
"type": "after",
"minutes": 45
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E6D4679D-E311-409A-879F-E3E88BB65FF0 status=success started=2026-12-03T18:53:53Z finished=2026-12-03T18:54:03Z
json_attempt_id=E6D4679D-E311-409A-879F-E3E88BB65FF0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=9325.9 ms
load=0.0 ms prefill=5591.1 ms
first_token=5647.4 ms generation=3680.5 ms total_runtime=9280.5 ms
json_decode=0.2 ms validation=35.4 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=360 output_tokens=25
resident_mb=795 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:53:53Z rss_mb=793 footprint_mb=189 available_mb=unavailable | after_context_ready@2026-12-03T18:53:53Z rss_mb=793 footprint_mb=189 available_mb=unavailable | before_prefill@2026-12-03T18:53:53Z rss_mb=793 footprint_mb=189 available_mb=unavailable | after_prefill@2026-12-03T18:53:59Z rss_mb=784 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T18:53:59Z rss_mb=784 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T18:54:03Z rss_mb=795 footprint_mb=191 available_mb=unavailable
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
attempt_id=A686A609-41CD-4798-8B39-17A7E3050FC3 status=success started=2026-12-03T18:54:03Z finished=2026-12-03T18:54:13Z
json_attempt_id=A686A609-41CD-4798-8B39-17A7E3050FC3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=10668.8 ms
load=0.0 ms prefill=5426.1 ms
first_token=5482.0 ms generation=5188.5 ms total_runtime=10623.8 ms
json_decode=0.3 ms validation=35.3 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=363 output_tokens=36
resident_mb=795 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:54:03Z rss_mb=795 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T18:54:03Z rss_mb=795 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T18:54:03Z rss_mb=795 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T18:54:08Z rss_mb=785 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T18:54:08Z rss_mb=785 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T18:54:13Z rss_mb=795 footprint_mb=191 available_mb=unavailable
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
attempt_id=33F2535A-BA95-447D-ABA8-AA9B2813E9EC status=success started=2026-12-03T18:54:13Z finished=2026-12-03T18:54:27Z
json_attempt_id=33F2535A-BA95-447D-ABA8-AA9B2813E9EC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=13686.8 ms
load=0.0 ms prefill=5649.8 ms
first_token=5761.9 ms generation=7915.3 ms total_runtime=13621.4 ms
json_decode=0.6 ms validation=49.8 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=376 output_tokens=43
resident_mb=796 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:54:13Z rss_mb=796 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T18:54:13Z rss_mb=796 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T18:54:13Z rss_mb=796 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T18:54:19Z rss_mb=759 footprint_mb=190 available_mb=unavailable | generation_0@2026-12-03T18:54:19Z rss_mb=759 footprint_mb=190 available_mb=unavailable | after_generation@2026-12-03T18:54:27Z rss_mb=692 footprint_mb=196 available_mb=unavailable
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
attempt_id=8847610A-E561-46BC-9FA3-4F7B8F83ABE5 status=success started=2026-12-03T18:54:27Z finished=2026-12-03T18:54:42Z
json_attempt_id=8847610A-E561-46BC-9FA3-4F7B8F83ABE5 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=14882.8 ms
load=0.0 ms prefill=5479.8 ms
first_token=5610.1 ms generation=9126.2 ms total_runtime=14671.1 ms
json_decode=15.2 ms validation=182.4 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=368 output_tokens=42
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:54:27Z rss_mb=688 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T18:54:27Z rss_mb=688 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T18:54:27Z rss_mb=699 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T18:54:32Z rss_mb=648 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T18:54:32Z rss_mb=648 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T18:54:42Z rss_mb=622 footprint_mb=198 available_mb=unavailable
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
attempt_id=1834D8FB-E84E-4CD4-99AF-EB873AC59100 status=success started=2026-12-03T18:54:42Z finished=2026-12-03T18:54:53Z
json_attempt_id=1834D8FB-E84E-4CD4-99AF-EB873AC59100 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=11533.8 ms
load=0.0 ms prefill=5969.1 ms
first_token=6260.6 ms generation=5254.4 ms total_runtime=11461.1 ms
json_decode=0.7 ms validation=41.9 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=360 output_tokens=32
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:54:42Z rss_mb=625 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T18:54:42Z rss_mb=625 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T18:54:42Z rss_mb=636 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T18:54:48Z rss_mb=656 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T18:54:48Z rss_mb=656 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T18:54:53Z rss_mb=674 footprint_mb=200 available_mb=unavailable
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
"type": "once",
"day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=52AB0293-0E15-433A-B2C6-60297F956339 status=failed started=2026-12-03T18:54:53Z finished=2026-12-03T18:55:03Z
json_attempt_id=52AB0293-0E15-433A-B2C6-60297F956339 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=10044.7 ms
load=0.0 ms prefill=5624.1 ms
first_token=5688.6 ms generation=4388.4 ms total_runtime=10030.4 ms
json_decode=0.3 ms validation=5.9 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=363 output_tokens=25
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:54:53Z rss_mb=674 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T18:54:53Z rss_mb=674 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T18:54:53Z rss_mb=675 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T18:54:59Z rss_mb=664 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T18:54:59Z rss_mb=664 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T18:55:03Z rss_mb=673 footprint_mb=202 available_mb=unavailable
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
"type": "once",
"day": "day_after_tomorrow",
"time": "23:10"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=523A8EBB-7617-4191-B72B-9097BEB3AD2F status=failed started=2026-12-03T18:55:03Z finished=2026-12-03T18:55:16Z
json_attempt_id=523A8EBB-7617-4191-B72B-9097BEB3AD2F json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=12797.5 ms
load=0.0 ms prefill=5609.9 ms
first_token=5686.4 ms generation=7156.1 ms total_runtime=12781.4 ms
json_decode=0.6 ms validation=7.1 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=366 output_tokens=39
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:55:03Z rss_mb=673 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T18:55:03Z rss_mb=673 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T18:55:03Z rss_mb=673 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T18:55:09Z rss_mb=643 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T18:55:09Z rss_mb=643 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T18:55:16Z rss_mb=672 footprint_mb=201 available_mb=unavailable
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
"type": "weekly",
"days": [
"friday"
],
"time": "13:45"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CF149642-24E2-481D-9162-2FFF1D12598A status=failed started=2026-12-03T18:55:16Z finished=2026-12-03T18:55:32Z
json_attempt_id=CF149642-24E2-481D-9162-2FFF1D12598A json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=16080.5 ms
load=0.0 ms prefill=5555.2 ms
first_token=5663.9 ms generation=10360.7 ms total_runtime=15998.3 ms
json_decode=19.7 ms validation=36.0 ms
system_tokens=293 fixed_prompt_tokens=350 text_budget_tokens=1186 input_limit=1536
input_tokens=368 output_tokens=40
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:55:16Z rss_mb=672 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T18:55:16Z rss_mb=672 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T18:55:16Z rss_mb=672 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T18:55:22Z rss_mb=662 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T18:55:22Z rss_mb=662 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T18:55:32Z rss_mb=619 footprint_mb=202 available_mb=unavailable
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
{
 "schedule": {
"type": "once",
"day": "2027-03-14",
"time": "02:30"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0DDC2D96-3401-4779-8927-FD0FE97425F5 status=failed started=2026-12-03T18:55:32Z finished=2026-12-03T18:55:46Z
json_attempt_id=0DDC2D96-3401-4779-8927-FD0FE97425F5 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v4 grammar_profile=typed-v4 sampler=greedy
request_total=13555.5 ms
load=0.0 ms prefill=6115.9 ms
first_token=6282.9 ms generation=7275.1 ms total_runtime=13509.7 ms
json_decode=3.8 ms validation=15.1 ms
system_tokens=293 fixed_prompt_tokens=351 text_budget_tokens=1185 input_limit=1536
input_tokens=370 output_tokens=45
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:55:32Z rss_mb=622 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T18:55:32Z rss_mb=622 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T18:55:32Z rss_mb=632 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T18:55:39Z rss_mb=660 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T18:55:39Z rss_mb=660 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T18:55:46Z rss_mb=671 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
