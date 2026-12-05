# LLM Lab 2026-12-03T20-00-41Z-59536503

Contract: spans-v5. Fixed contexts; exact final draft comparison.

Correct: 10/10 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 7 |
| SAFE_REJECTION | 3 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 8872.5 ms; median: 8606.0 ms; p95 (nearest rank): 12174.0 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0BDDBD43-FEC2-4AB8-BEE3-590C4CBD3767 status=success started=2026-12-03T20:00:41Z finished=2026-12-03T20:00:49Z
json_attempt_id=0BDDBD43-FEC2-4AB8-BEE3-590C4CBD3767 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7850.7 ms
load=897.5 ms prefill=4814.7 ms
first_token=6377.7 ms generation=1401.8 ms total_runtime=7678.5 ms
json_decode=19.1 ms validation=88.1 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=242 output_tokens=6
resident_mb=794 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T20:00:41Z rss_mb=12 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T20:00:42Z rss_mb=676 footprint_mb=93 available_mb=unavailable | after_context_ready@2026-12-03T20:00:42Z rss_mb=721 footprint_mb=138 available_mb=unavailable | before_prefill@2026-12-03T20:00:42Z rss_mb=721 footprint_mb=139 available_mb=unavailable | after_prefill@2026-12-03T20:00:47Z rss_mb=758 footprint_mb=176 available_mb=unavailable | generation_0@2026-12-03T20:00:47Z rss_mb=758 footprint_mb=176 available_mb=unavailable | after_generation@2026-12-03T20:00:49Z rss_mb=794 footprint_mb=181 available_mb=unavailable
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
attempt_id=142EE43D-E423-4D27-9317-37BAC5CAF0C2 status=success started=2026-12-03T20:00:49Z finished=2026-12-03T20:00:57Z
json_attempt_id=142EE43D-E423-4D27-9317-37BAC5CAF0C2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8077.6 ms
load=0.0 ms prefill=4534.8 ms
first_token=4624.4 ms generation=3482.7 ms total_runtime=8027.8 ms
json_decode=0.6 ms validation=37.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=17
resident_mb=796 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:00:49Z rss_mb=795 footprint_mb=182 available_mb=unavailable | after_context_ready@2026-12-03T20:00:49Z rss_mb=795 footprint_mb=182 available_mb=unavailable | before_prefill@2026-12-03T20:00:49Z rss_mb=795 footprint_mb=182 available_mb=unavailable | after_prefill@2026-12-03T20:00:53Z rss_mb=778 footprint_mb=178 available_mb=unavailable | generation_0@2026-12-03T20:00:53Z rss_mb=778 footprint_mb=178 available_mb=unavailable | after_generation@2026-12-03T20:00:57Z rss_mb=796 footprint_mb=181 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 16:25","preferenceText":"без будильника и без календаря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=757CE237-D14C-44A2-8AD8-422D279B540C status=success started=2026-12-03T20:00:57Z finished=2026-12-03T20:01:09Z
json_attempt_id=757CE237-D14C-44A2-8AD8-422D279B540C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=12226.2 ms
load=0.0 ms prefill=5163.1 ms
first_token=5229.3 ms generation=6997.5 ms total_runtime=12174.0 ms
json_decode=0.3 ms validation=37.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=263 output_tokens=34
resident_mb=797 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:00:57Z rss_mb=796 footprint_mb=181 available_mb=unavailable | after_context_ready@2026-12-03T20:00:57Z rss_mb=796 footprint_mb=181 available_mb=unavailable | before_prefill@2026-12-03T20:00:57Z rss_mb=796 footprint_mb=181 available_mb=unavailable | after_prefill@2026-12-03T20:01:02Z rss_mb=786 footprint_mb=179 available_mb=unavailable | generation_0@2026-12-03T20:01:02Z rss_mb=786 footprint_mb=179 available_mb=unavailable | after_generation@2026-12-03T20:01:09Z rss_mb=797 footprint_mb=182 available_mb=unavailable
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
attempt_id=13D49872-4393-4E35-BCB1-53ECFAA48C86 status=success started=2026-12-03T20:01:09Z finished=2026-12-03T20:01:19Z
json_attempt_id=13D49872-4393-4E35-BCB1-53ECFAA48C86 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9739.9 ms
load=0.0 ms prefill=4962.0 ms
first_token=5047.9 ms generation=4721.0 ms total_runtime=9694.3 ms
json_decode=0.2 ms validation=29.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=22
resident_mb=797 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:09Z rss_mb=797 footprint_mb=182 available_mb=unavailable | after_context_ready@2026-12-03T20:01:09Z rss_mb=797 footprint_mb=182 available_mb=unavailable | before_prefill@2026-12-03T20:01:09Z rss_mb=797 footprint_mb=182 available_mb=unavailable | after_prefill@2026-12-03T20:01:14Z rss_mb=787 footprint_mb=180 available_mb=unavailable | generation_0@2026-12-03T20:01:14Z rss_mb=787 footprint_mb=180 available_mb=unavailable | after_generation@2026-12-03T20:01:19Z rss_mb=797 footprint_mb=182 available_mb=unavailable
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
attempt_id=87C0B77B-4D13-4D24-ACB7-88122806190B status=success started=2026-12-03T20:01:19Z finished=2026-12-03T20:01:27Z
json_attempt_id=87C0B77B-4D13-4D24-ACB7-88122806190B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8203.6 ms
load=0.0 ms prefill=6334.9 ms
first_token=6427.9 ms generation=1816.7 ms total_runtime=8165.3 ms
json_decode=0.4 ms validation=24.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=10
resident_mb=797 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:19Z rss_mb=797 footprint_mb=182 available_mb=unavailable | after_context_ready@2026-12-03T20:01:19Z rss_mb=797 footprint_mb=182 available_mb=unavailable | before_prefill@2026-12-03T20:01:19Z rss_mb=797 footprint_mb=182 available_mb=unavailable | after_prefill@2026-12-03T20:01:25Z rss_mb=620 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T20:01:25Z rss_mb=620 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T20:01:27Z rss_mb=716 footprint_mb=194 available_mb=unavailable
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
attempt_id=B91D43A1-E0E0-436B-93DD-4529FC401728 status=failed started=2026-12-03T20:01:27Z finished=2026-12-03T20:01:34Z
json_attempt_id=B91D43A1-E0E0-436B-93DD-4529FC401728 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6815.5 ms
load=0.0 ms prefill=4138.6 ms
first_token=4201.0 ms generation=2649.0 ms total_runtime=6798.0 ms
json_decode=0.2 ms validation=5.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=14
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:27Z rss_mb=717 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T20:01:27Z rss_mb=717 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T20:01:27Z rss_mb=717 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T20:01:31Z rss_mb=702 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T20:01:31Z rss_mb=702 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T20:01:34Z rss_mb=720 footprint_mb=194 available_mb=unavailable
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
attempt_id=BDD16476-2340-4D4F-A6D3-581EEFF663FE status=failed started=2026-12-03T20:01:34Z finished=2026-12-03T20:01:43Z
json_attempt_id=BDD16476-2340-4D4F-A6D3-581EEFF663FE json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9061.9 ms
load=0.0 ms prefill=4863.5 ms
first_token=4948.5 ms generation=4170.4 ms total_runtime=9046.6 ms
json_decode=0.4 ms validation=6.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=21
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:34Z rss_mb=720 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T20:01:34Z rss_mb=720 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T20:01:34Z rss_mb=721 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T20:01:39Z rss_mb=711 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T20:01:39Z rss_mb=711 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T20:01:43Z rss_mb=721 footprint_mb=194 available_mb=unavailable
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
attempt_id=11EAB44E-6925-4294-ACF0-5C8FCB3B1678 status=failed started=2026-12-03T20:01:43Z finished=2026-12-03T20:01:53Z
json_attempt_id=11EAB44E-6925-4294-ACF0-5C8FCB3B1678 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9959.0 ms
load=0.0 ms prefill=5295.5 ms
first_token=5371.1 ms generation=4619.7 ms total_runtime=9928.5 ms
json_decode=0.4 ms validation=13.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=21
resident_mb=727 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:43Z rss_mb=721 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T20:01:43Z rss_mb=721 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T20:01:43Z rss_mb=721 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T20:01:48Z rss_mb=719 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T20:01:48Z rss_mb=719 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T20:01:53Z rss_mb=727 footprint_mb=194 available_mb=unavailable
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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=17BDA86E-9697-4383-8C26-1937AC4331ED status=success started=2026-12-03T20:01:53Z finished=2026-12-03T20:02:00Z
json_attempt_id=17BDA86E-9697-4383-8C26-1937AC4331ED json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6653.0 ms
load=0.0 ms prefill=5011.0 ms
first_token=5194.9 ms generation=1490.2 ms total_runtime=6556.4 ms
json_decode=0.2 ms validation=29.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=6
resident_mb=726 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:01:53Z rss_mb=726 footprint_mb=193 available_mb=unavailable | after_context_ready@2026-12-03T20:01:53Z rss_mb=726 footprint_mb=193 available_mb=unavailable | before_prefill@2026-12-03T20:01:53Z rss_mb=726 footprint_mb=193 available_mb=unavailable | after_prefill@2026-12-03T20:01:58Z rss_mb=705 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T20:01:58Z rss_mb=705 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T20:02:00Z rss_mb=701 footprint_mb=197 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 15:20","preferenceText":"без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8D508965-EAC8-41E6-BAB4-63E55DE45EC6 status=success started=2026-12-03T20:02:00Z finished=2026-12-03T20:02:10Z
json_attempt_id=8D508965-EAC8-41E6-BAB4-63E55DE45EC6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=10695.7 ms
load=0.0 ms prefill=4911.2 ms
first_token=4997.2 ms generation=5733.4 ms total_runtime=10655.6 ms
json_decode=0.2 ms validation=27.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=259 output_tokens=28
resident_mb=701 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:02:00Z rss_mb=701 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T20:02:00Z rss_mb=701 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T20:02:00Z rss_mb=701 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T20:02:05Z rss_mb=682 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T20:02:05Z rss_mb=682 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T20:02:10Z rss_mb=700 footprint_mb=197 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
