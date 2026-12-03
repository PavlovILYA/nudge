# LLM Lab 2026-12-03T19-56-38Z-E0829FE2

Contract: flat-opt-v2. Fixed contexts; exact final draft comparison.

Correct: 9/10 (90.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 3 |
| FALSE_REJECTION | 1 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 7829.2 ms; median: 7722.5 ms; p95 (nearest rank): 10767.5 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| action_preservation | 2 | 2 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 0 | 1 |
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
| heldout_v07 | FALSE_REJECTION |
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
{"title":"Сходить в магазин"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A962B71C-D370-4BB0-AE00-1C627F84CB5E status=success started=2026-12-03T19:56:38Z finished=2026-12-03T19:56:44Z
json_attempt_id=A962B71C-D370-4BB0-AE00-1C627F84CB5E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=5790.7 ms
load=663.3 ms prefill=3123.4 ms
first_token=4482.1 ms generation=1216.4 ms total_runtime=5633.6 ms
json_decode=0.8 ms validation=88.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=189 output_tokens=8
resident_mb=793 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T19:56:38Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T19:56:39Z rss_mb=674 footprint_mb=102 available_mb=unavailable | after_context_ready@2026-12-03T19:56:39Z rss_mb=720 footprint_mb=147 available_mb=unavailable | before_prefill@2026-12-03T19:56:39Z rss_mb=720 footprint_mb=147 available_mb=unavailable | after_prefill@2026-12-03T19:56:43Z rss_mb=757 footprint_mb=185 available_mb=unavailable | generation_0@2026-12-03T19:56:43Z rss_mb=757 footprint_mb=185 available_mb=unavailable | after_generation@2026-12-03T19:56:44Z rss_mb=793 footprint_mb=191 available_mb=unavailable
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
{"title":"Купить молока","dayOffset":1,"hour":10,"minute":0}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5CCCA705-B36F-413C-A335-3E9AFD5DD1D0 status=success started=2026-12-03T19:56:44Z finished=2026-12-03T19:56:52Z
json_attempt_id=5CCCA705-B36F-413C-A335-3E9AFD5DD1D0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=7667.5 ms
load=0.0 ms prefill=3264.1 ms
first_token=3334.3 ms generation=4283.1 ms total_runtime=7556.2 ms
json_decode=0.3 ms validation=69.7 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=25
resident_mb=796 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:56:44Z rss_mb=795 footprint_mb=192 available_mb=unavailable | after_context_ready@2026-12-03T19:56:44Z rss_mb=795 footprint_mb=192 available_mb=unavailable | before_prefill@2026-12-03T19:56:44Z rss_mb=795 footprint_mb=192 available_mb=unavailable | after_prefill@2026-12-03T19:56:47Z rss_mb=785 footprint_mb=190 available_mb=unavailable | generation_0@2026-12-03T19:56:47Z rss_mb=785 footprint_mb=190 available_mb=unavailable | after_generation@2026-12-03T19:56:51Z rss_mb=796 footprint_mb=190 available_mb=unavailable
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
{"title":"Отправить чертёж","dayOffset":1,"hour":16,"minute":25,"alarm":false,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=371ECE10-1EA2-4D63-85DC-DFD71EF54D1C status=success started=2026-12-03T19:56:52Z finished=2026-12-03T19:57:02Z
json_attempt_id=371ECE10-1EA2-4D63-85DC-DFD71EF54D1C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=10894.3 ms
load=0.0 ms prefill=3958.9 ms
first_token=4037.6 ms generation=6799.9 ms total_runtime=10767.5 ms
json_decode=0.3 ms validation=73.2 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=210 output_tokens=36
resident_mb=797 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:56:52Z rss_mb=797 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T19:56:52Z rss_mb=797 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T19:56:52Z rss_mb=797 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T19:56:56Z rss_mb=772 footprint_mb=188 available_mb=unavailable | generation_0@2026-12-03T19:56:56Z rss_mb=772 footprint_mb=188 available_mb=unavailable | after_generation@2026-12-03T19:57:02Z rss_mb=724 footprint_mb=196 available_mb=unavailable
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
{"title":"Разбирать архив","hour":19,"minute":15,"repeatUnit":"weekdays","interval":2,"weekdays":[5,7]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B04A9759-FF5E-4507-9C75-35C94C0E50FF status=success started=2026-12-03T19:57:02Z finished=2026-12-03T19:57:12Z
json_attempt_id=B04A9759-FF5E-4507-9C75-35C94C0E50FF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=9503.8 ms
load=0.0 ms prefill=3966.3 ms
first_token=4065.4 ms generation=5403.4 ms total_runtime=9380.6 ms
json_decode=0.4 ms validation=68.0 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=36
resident_mb=726 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:03Z rss_mb=725 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T19:57:03Z rss_mb=725 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T19:57:03Z rss_mb=726 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T19:57:06Z rss_mb=700 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T19:57:06Z rss_mb=700 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T19:57:12Z rss_mb=726 footprint_mb=198 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Flat recurrence differs from source")

Differences: Expected draft; rejected with parameters_conflict

Original generation (before Swift normalization):
```json
{"title":"Передавать показания воды","repeatUnit":"months","interval":2,"monthDay":17}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A6898C60-1D5D-4663-B62F-6E7E7ACF816E status=failed started=2026-12-03T19:57:12Z finished=2026-12-03T19:57:20Z
json_attempt_id=A6898C60-1D5D-4663-B62F-6E7E7ACF816E json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=7994.6 ms
load=0.0 ms prefill=2939.6 ms
first_token=3059.2 ms generation=4940.3 ms total_runtime=7888.8 ms
json_decode=0.3 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=24
resident_mb=727 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:12Z rss_mb=727 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T19:57:12Z rss_mb=727 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T19:57:12Z rss_mb=728 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T19:57:15Z rss_mb=716 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T19:57:15Z rss_mb=716 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T19:57:20Z rss_mb=727 footprint_mb=200 available_mb=unavailable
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
{"title":"Оформить страховку","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=433A6995-2EF4-40C8-A575-39363F61DA07 status=failed started=2026-12-03T19:57:20Z finished=2026-12-03T19:57:27Z
json_attempt_id=433A6995-2EF4-40C8-A575-39363F61DA07 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=6694.5 ms
load=0.0 ms prefill=3593.1 ms
first_token=3677.6 ms generation=3032.9 ms total_runtime=6657.1 ms
json_decode=0.2 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=21
resident_mb=728 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:20Z rss_mb=727 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T19:57:20Z rss_mb=727 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T19:57:20Z rss_mb=728 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T19:57:24Z rss_mb=710 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T19:57:24Z rss_mb=710 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T19:57:27Z rss_mb=728 footprint_mb=200 available_mb=unavailable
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
{"title":"Встретить курьера","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A8E9DFFE-6C60-4A74-8D21-F91A58698CFE status=failed started=2026-12-03T19:57:27Z finished=2026-12-03T19:57:34Z
json_attempt_id=A8E9DFFE-6C60-4A74-8D21-F91A58698CFE json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=6922.9 ms
load=0.0 ms prefill=3707.5 ms
first_token=3786.7 ms generation=3153.1 ms total_runtime=6882.5 ms
json_decode=0.2 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=200 output_tokens=22
resident_mb=729 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:27Z rss_mb=728 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T19:57:27Z rss_mb=728 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T19:57:27Z rss_mb=729 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T19:57:30Z rss_mb=711 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T19:57:30Z rss_mb=711 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T19:57:34Z rss_mb=729 footprint_mb=201 available_mb=unavailable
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
{"title":"Каждую последнюю пятницу в 13:45 отправлять ведомость","issues":["recurrence_unsupported"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5AB00CAA-1710-4CA6-93F7-C9412B5ED91F status=failed started=2026-12-03T19:57:34Z finished=2026-12-03T19:57:43Z
json_attempt_id=5AB00CAA-1710-4CA6-93F7-C9412B5ED91F json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=9524.5 ms
load=0.0 ms prefill=3299.1 ms
first_token=3378.3 ms generation=6156.4 ms total_runtime=9478.5 ms
json_decode=0.5 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=36
resident_mb=729 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:34Z rss_mb=729 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T19:57:34Z rss_mb=729 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T19:57:34Z rss_mb=730 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T19:57:37Z rss_mb=704 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T19:57:37Z rss_mb=704 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T19:57:43Z rss_mb=725 footprint_mb=202 available_mb=unavailable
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
{"title":"Позвонить в компанию А"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DFBF399F-847E-49A8-B75D-DBE8A635187E status=success started=2026-12-03T19:57:43Z finished=2026-12-03T19:57:48Z
json_attempt_id=DFBF399F-847E-49A8-B75D-DBE8A635187E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=5022.2 ms
load=0.0 ms prefill=3192.1 ms
first_token=3260.1 ms generation=1705.5 ms total_runtime=4916.7 ms
json_decode=0.2 ms validation=66.9 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=12
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:43Z rss_mb=725 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T19:57:43Z rss_mb=725 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T19:57:43Z rss_mb=725 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T19:57:46Z rss_mb=715 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T19:57:46Z rss_mb=715 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T19:57:48Z rss_mb=725 footprint_mb=202 available_mb=unavailable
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
{"title":"Позвонить в компанию А","dayOffset":1,"hour":15,"minute":20,"alarm":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=10CE004F-E336-4D5C-A242-28B838661514 status=success started=2026-12-03T19:57:48Z finished=2026-12-03T19:57:57Z
json_attempt_id=10CE004F-E336-4D5C-A242-28B838661514 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=91 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v2 sampler=greedy
request_total=9236.1 ms
load=0.0 ms prefill=3599.2 ms
first_token=3655.5 ms generation=5522.9 ms total_runtime=9130.6 ms
json_decode=0.3 ms validation=69.3 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=206 output_tokens=34
resident_mb=726 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T19:57:48Z rss_mb=726 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T19:57:48Z rss_mb=726 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T19:57:48Z rss_mb=726 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T19:57:52Z rss_mb=714 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T19:57:52Z rss_mb=714 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T19:57:57Z rss_mb=710 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
