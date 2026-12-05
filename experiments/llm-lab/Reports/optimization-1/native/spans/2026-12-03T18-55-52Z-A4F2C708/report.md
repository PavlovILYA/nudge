# LLM Lab 2026-12-03T18-55-52Z-A4F2C708

Contract: spans-v4. Fixed contexts; exact final draft comparison.

Correct: 10/10 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 4 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 8533.1 ms; median: 8110.0 ms; p95 (nearest rank): 13402.6 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5609EAC6-6AA7-435F-9D0D-27CB262E285F status=success started=2026-12-03T18:55:52Z finished=2026-12-03T18:56:00Z
json_attempt_id=5609EAC6-6AA7-435F-9D0D-27CB262E285F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=7705.9 ms
load=785.6 ms prefill=5157.5 ms
first_token=6604.2 ms generation=1120.5 ms total_runtime=7608.5 ms
json_decode=0.4 ms validation=42.6 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=304 output_tokens=6
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T18:55:52Z rss_mb=11 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T18:55:54Z rss_mb=675 footprint_mb=94 available_mb=unavailable | after_context_ready@2026-12-03T18:55:54Z rss_mb=721 footprint_mb=139 available_mb=unavailable | before_prefill@2026-12-03T18:55:54Z rss_mb=721 footprint_mb=139 available_mb=unavailable | after_prefill@2026-12-03T18:55:59Z rss_mb=757 footprint_mb=176 available_mb=unavailable | generation_0@2026-12-03T18:55:59Z rss_mb=757 footprint_mb=176 available_mb=unavailable | after_generation@2026-12-03T18:56:00Z rss_mb=794 footprint_mb=182 available_mb=unavailable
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
{"dateText":"Через 45 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=54AC18DE-A26C-41B6-959D-4FC967FF7576 status=success started=2026-12-03T18:56:00Z finished=2026-12-03T18:56:07Z
json_attempt_id=54AC18DE-A26C-41B6-959D-4FC967FF7576 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=7330.5 ms
load=0.0 ms prefill=5486.3 ms
first_token=5576.2 ms generation=1798.5 ms total_runtime=7296.2 ms
json_decode=0.5 ms validation=22.6 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=309 output_tokens=11
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:00Z rss_mb=794 footprint_mb=182 available_mb=unavailable | after_context_ready@2026-12-03T18:56:00Z rss_mb=794 footprint_mb=182 available_mb=unavailable | before_prefill@2026-12-03T18:56:00Z rss_mb=794 footprint_mb=182 available_mb=unavailable | after_prefill@2026-12-03T18:56:05Z rss_mb=682 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T18:56:05Z rss_mb=682 footprint_mb=189 available_mb=unavailable | after_generation@2026-12-03T18:56:07Z rss_mb=712 footprint_mb=192 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4440A1F9-77D4-4073-B91D-899F1E5321DF status=success started=2026-12-03T18:56:07Z finished=2026-12-03T18:56:15Z
json_attempt_id=4440A1F9-77D4-4073-B91D-899F1E5321DF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=7984.1 ms
load=0.0 ms prefill=4918.0 ms
first_token=4988.0 ms generation=2968.8 ms total_runtime=7897.1 ms
json_decode=0.2 ms validation=79.1 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=312 output_tokens=17
resident_mb=713 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:07Z rss_mb=713 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T18:56:07Z rss_mb=713 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T18:56:07Z rss_mb=713 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T18:56:12Z rss_mb=696 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T18:56:12Z rss_mb=696 footprint_mb=189 available_mb=unavailable | after_generation@2026-12-03T18:56:15Z rss_mb=713 footprint_mb=192 available_mb=unavailable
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
 "dateText": "Завтра",
 "timeText": "в 16:25",
 "preferenceText": "без будильника и без календаря"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4C7E5B00-DA5C-465F-A12E-781E073B4096 status=success started=2026-12-03T18:56:15Z finished=2026-12-03T18:56:29Z
json_attempt_id=4C7E5B00-DA5C-465F-A12E-781E073B4096 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=13437.6 ms
load=0.0 ms prefill=5307.0 ms
first_token=5368.6 ms generation=8083.6 ms total_runtime=13402.6 ms
json_decode=0.3 ms validation=21.3 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=325 output_tokens=47
resident_mb=714 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:15Z rss_mb=714 footprint_mb=192 available_mb=unavailable | after_context_ready@2026-12-03T18:56:15Z rss_mb=714 footprint_mb=192 available_mb=unavailable | before_prefill@2026-12-03T18:56:15Z rss_mb=714 footprint_mb=192 available_mb=unavailable | after_prefill@2026-12-03T18:56:21Z rss_mb=704 footprint_mb=190 available_mb=unavailable | generation_0@2026-12-03T18:56:21Z rss_mb=704 footprint_mb=190 available_mb=unavailable | after_generation@2026-12-03T18:56:29Z rss_mb=705 footprint_mb=193 available_mb=unavailable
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
{"timeText":"в 19:15","repeatText":"Каждый четверг и субботу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=327D3F44-3AEE-4459-B0C2-3C4EA3787834 status=success started=2026-12-03T18:56:29Z finished=2026-12-03T18:56:37Z
json_attempt_id=327D3F44-3AEE-4459-B0C2-3C4EA3787834 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=8601.8 ms
load=0.0 ms prefill=4681.2 ms
first_token=4761.5 ms generation=3781.1 ms total_runtime=8471.7 ms
json_decode=0.2 ms validation=119.7 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=317 output_tokens=22
resident_mb=706 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:29Z rss_mb=706 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T18:56:29Z rss_mb=706 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T18:56:29Z rss_mb=706 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T18:56:33Z rss_mb=647 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T18:56:33Z rss_mb=647 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T18:56:37Z rss_mb=678 footprint_mb=194 available_mb=unavailable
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
{"repeatText":"17 числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4E0B79E1-6BB7-44D3-A613-135CB4B58572 status=success started=2026-12-03T18:56:37Z finished=2026-12-03T18:56:44Z
json_attempt_id=4E0B79E1-6BB7-44D3-A613-135CB4B58572 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=6390.4 ms
load=0.0 ms prefill=4693.1 ms
first_token=4783.9 ms generation=1609.5 ms total_runtime=6344.9 ms
json_decode=0.3 ms validation=23.6 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=309 output_tokens=10
resident_mb=679 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:37Z rss_mb=678 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T18:56:37Z rss_mb=678 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T18:56:37Z rss_mb=678 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T18:56:42Z rss_mb=668 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T18:56:42Z rss_mb=668 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T18:56:44Z rss_mb=679 footprint_mb=194 available_mb=unavailable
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
{"dateText":"31 апреля 2027 года"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=44284F92-3725-49F1-A541-52E23D2FAA61 status=failed started=2026-12-03T18:56:44Z finished=2026-12-03T18:56:52Z
json_attempt_id=44284F92-3725-49F1-A541-52E23D2FAA61 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=8647.0 ms
load=0.0 ms prefill=5156.2 ms
first_token=5380.5 ms generation=3385.1 ms total_runtime=8597.3 ms
json_decode=1.6 ms validation=13.1 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=312 output_tokens=14
resident_mb=679 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:44Z rss_mb=679 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T18:56:44Z rss_mb=679 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T18:56:44Z rss_mb=679 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T18:56:49Z rss_mb=599 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T18:56:49Z rss_mb=599 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T18:56:52Z rss_mb=661 footprint_mb=196 available_mb=unavailable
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
{"dateText":"Послезавтра","timeText":"в 24:10"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F7EC7B5C-9857-4C95-88A6-89C7AEC1F590 status=failed started=2026-12-03T18:56:52Z finished=2026-12-03T18:57:00Z
json_attempt_id=F7EC7B5C-9857-4C95-88A6-89C7AEC1F590 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=7854.6 ms
load=0.0 ms prefill=4757.2 ms
first_token=4884.6 ms generation=3003.3 ms total_runtime=7835.6 ms
json_decode=0.2 ms validation=5.9 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=315 output_tokens=21
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:56:52Z rss_mb=661 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T18:56:52Z rss_mb=662 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T18:56:53Z rss_mb=671 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T18:56:57Z rss_mb=654 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T18:56:57Z rss_mb=654 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T18:57:00Z rss_mb=672 footprint_mb=196 available_mb=unavailable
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
{"timeText":"в 13:45","repeatText":"Каждую последнюю пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5A4FA689-720F-4897-8F4E-C98B04E5F52D status=failed started=2026-12-03T18:57:00Z finished=2026-12-03T18:57:09Z
json_attempt_id=5A4FA689-720F-4897-8F4E-C98B04E5F52D json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=8341.8 ms
load=0.0 ms prefill=4648.5 ms
first_token=4727.5 ms generation=3643.4 ms total_runtime=8322.9 ms
json_decode=0.2 ms validation=7.9 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=317 output_tokens=21
resident_mb=676 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:57:00Z rss_mb=672 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T18:57:00Z rss_mb=672 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T18:57:00Z rss_mb=672 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T18:57:05Z rss_mb=662 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T18:57:05Z rss_mb=662 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T18:57:09Z rss_mb=676 footprint_mb=195 available_mb=unavailable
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
{"dateText":"14 марта 2027 года","timeText":"в 02:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6C680451-50CE-4438-9C3A-F9EF0700F07C status=failed started=2026-12-03T18:57:09Z finished=2026-12-03T18:57:18Z
json_attempt_id=6C680451-50CE-4438-9C3A-F9EF0700F07C json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v4 grammar_profile=spans-v4 sampler=greedy
request_total=9579.3 ms
load=0.0 ms prefill=5051.2 ms
first_token=5137.0 ms generation=4484.2 ms total_runtime=9554.2 ms
json_decode=0.2 ms validation=17.2 ms
system_tokens=242 fixed_prompt_tokens=300 text_budget_tokens=1236 input_limit=1536
input_tokens=319 output_tokens=25
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T18:57:09Z rss_mb=675 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T18:57:09Z rss_mb=675 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T18:57:09Z rss_mb=676 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T18:57:14Z rss_mb=641 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T18:57:14Z rss_mb=641 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T18:57:18Z rss_mb=672 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
