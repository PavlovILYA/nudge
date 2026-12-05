# LLM Lab 2026-12-03T20-36-08Z-7DC35C8F

Contract: flat-opt-v3. Fixed contexts; exact final draft comparison.

Correct: 10/10 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 8 |
| SAFE_REJECTION | 2 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 14761.8 ms; median: 11967.1 ms; p95 (nearest rank): 29994.3 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_weekday_set | 1 | 1 |
| invalid | 1 | 1 |
| preferences | 1 | 1 |
| relative | 1 | 1 |
| repeat | 4 | 4 |

## Cases

| Case | Classification |
|---|---|
| heldout_v07 | PASS |
| heldout_v06 | PASS |
| relative_ten_words | PASS |
| every_two_weeks | PASS |
| every_two_hours | PASS |
| every_three_days | PASS |
| monthly_fifth | PASS |
| explicit_calendar_on | PASS |
| two_clock_ambiguity | SAFE_REJECTION |
| zero_relative | SAFE_REJECTION |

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
attempt_id=77FA4C8E-DF99-4201-9540-2EF624E8BDF7 status=success started=2026-12-03T20:36:08Z finished=2026-12-03T20:36:21Z
json_attempt_id=77FA4C8E-DF99-4201-9540-2EF624E8BDF7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=12659.6 ms
load=924.6 ms prefill=4377.1 ms
first_token=6090.5 ms generation=6221.4 ms total_runtime=12236.1 ms
json_decode=8.7 ms validation=127.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=24
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T20:36:08Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T20:36:10Z rss_mb=674 footprint_mb=93 available_mb=unavailable | after_context_ready@2026-12-03T20:36:10Z rss_mb=720 footprint_mb=138 available_mb=unavailable | before_prefill@2026-12-03T20:36:10Z rss_mb=720 footprint_mb=138 available_mb=unavailable | after_prefill@2026-12-03T20:36:14Z rss_mb=702 footprint_mb=182 available_mb=unavailable | generation_0@2026-12-03T20:36:14Z rss_mb=702 footprint_mb=182 available_mb=unavailable | after_generation@2026-12-03T20:36:21Z rss_mb=720 footprint_mb=187 available_mb=unavailable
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
{"title":"Разбирать архив","hour":19,"minute":15,"repeatUnit":"weekdays","interval":1,"weekdays":[5,7]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=01991DCA-263F-47AF-B132-737405DD9699 status=success started=2026-12-03T20:36:21Z finished=2026-12-03T20:36:40Z
json_attempt_id=01991DCA-263F-47AF-B132-737405DD9699 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=18819.2 ms
load=0.0 ms prefill=4345.2 ms
first_token=4423.3 ms generation=12932.6 ms total_runtime=17641.8 ms
json_decode=241.6 ms validation=766.4 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=202 output_tokens=35
resident_mb=723 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:36:21Z rss_mb=723 footprint_mb=188 available_mb=unavailable | after_context_ready@2026-12-03T20:36:21Z rss_mb=723 footprint_mb=188 available_mb=unavailable | before_prefill@2026-12-03T20:36:21Z rss_mb=727 footprint_mb=188 available_mb=unavailable | after_prefill@2026-12-03T20:36:25Z rss_mb=717 footprint_mb=186 available_mb=unavailable | generation_0@2026-12-03T20:36:25Z rss_mb=717 footprint_mb=186 available_mb=unavailable | after_generation@2026-12-03T20:36:38Z rss_mb=597 footprint_mb=191 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_ten_words: PASS

Input: Напомни через десять минут позвонить маме

Normalized: Напомни через десять минут позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:10:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Напомни через десять минут позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T09:10:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","relativeMinutes":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CE4DECB9-7965-4F51-A47C-A3684352EB87 status=success started=2026-12-03T20:36:40Z finished=2026-12-03T20:36:50Z
json_attempt_id=CE4DECB9-7965-4F51-A47C-A3684352EB87 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9624.7 ms
load=0.0 ms prefill=4827.3 ms
first_token=5451.8 ms generation=4194.6 ms total_runtime=9459.4 ms
json_decode=0.6 ms validation=108.1 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=197 output_tokens=17
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:36:40Z rss_mb=552 footprint_mb=193 available_mb=unavailable | after_context_ready@2026-12-03T20:36:40Z rss_mb=552 footprint_mb=193 available_mb=unavailable | before_prefill@2026-12-03T20:36:41Z rss_mb=587 footprint_mb=193 available_mb=unavailable | after_prefill@2026-12-03T20:36:45Z rss_mb=625 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T20:36:45Z rss_mb=625 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T20:36:50Z rss_mb=668 footprint_mb=194 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_weeks: PASS

Input: Каждые 2 недели в 15:00 проверить отчёт

Normalized: Каждые 2 недели в 15:00 проверить отчёт

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T12:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 2,
      "unit" : "weeks",
      "weekdays" : [

      ]
    },
    "title" : "Проверить отчёт"
  },
  "normalizedText" : "Каждые 2 недели в 15:00 проверить отчёт",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T12:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 2,
    "unit" : "weeks",
    "weekdays" : [

    ]
  },
  "title" : "Проверить отчёт"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить отчёт","hour":15,"minute":0,"repeatUnit":"weeks","interval":2}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=024BD8B4-4156-4936-B342-4625DB10A374 status=success started=2026-12-03T20:36:50Z finished=2026-12-03T20:37:00Z
json_attempt_id=024BD8B4-4156-4936-B342-4625DB10A374 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=10493.6 ms
load=0.0 ms prefill=4447.8 ms
first_token=4548.5 ms generation=5820.2 ms total_runtime=10317.3 ms
json_decode=0.9 ms validation=116.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=201 output_tokens=26
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:36:50Z rss_mb=669 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T20:36:50Z rss_mb=669 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T20:36:50Z rss_mb=669 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T20:36:54Z rss_mb=652 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T20:36:54Z rss_mb=652 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T20:37:00Z rss_mb=629 footprint_mb=195 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_hours: PASS

Input: Каждые 2 часа проверять прибор

Normalized: Каждые 2 часа проверять прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T11:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 2,
      "unit" : "hours",
      "weekdays" : [

      ]
    },
    "title" : "Проверять прибор"
  },
  "normalizedText" : "Каждые 2 часа проверять прибор",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T11:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 2,
    "unit" : "hours",
    "weekdays" : [

    ]
  },
  "title" : "Проверять прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверять прибор","repeatUnit":"hours","interval":2}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8DC3B257-14B9-4C54-ACCF-A3D40DF1867A status=success started=2026-12-03T20:37:00Z finished=2026-12-03T20:37:10Z
json_attempt_id=8DC3B257-14B9-4C54-ACCF-A3D40DF1867A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9271.8 ms
load=0.0 ms prefill=4517.0 ms
first_token=4912.7 ms generation=4290.6 ms total_runtime=9134.3 ms
json_decode=0.4 ms validation=54.5 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=194 output_tokens=17
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:37:01Z rss_mb=631 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T20:37:01Z rss_mb=631 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T20:37:01Z rss_mb=639 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T20:37:05Z rss_mb=632 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T20:37:05Z rss_mb=632 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T20:37:10Z rss_mb=668 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_three_days: PASS

Input: Каждые 3 дня в 09:00 поливать цветы

Normalized: Каждые 3 дня в 09:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 3,
      "unit" : "days",
      "weekdays" : [

      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждые 3 дня в 09:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 3,
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Поливать цветы","hour":9,"minute":0,"repeatUnit":"days","interval":3}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B8C54EF0-32BF-4E7C-B5B4-369814ED8B9C status=success started=2026-12-03T20:37:10Z finished=2026-12-03T20:37:22Z
json_attempt_id=B8C54EF0-32BF-4E7C-B5B4-369814ED8B9C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=11875.6 ms
load=0.0 ms prefill=4637.9 ms
first_token=4730.4 ms generation=7031.6 ms total_runtime=11698.1 ms
json_decode=0.4 ms validation=113.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=201 output_tokens=25
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:37:10Z rss_mb=670 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T20:37:10Z rss_mb=670 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T20:37:10Z rss_mb=670 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T20:37:14Z rss_mb=660 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T20:37:14Z rss_mb=660 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T20:37:21Z rss_mb=668 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## monthly_fifth: PASS

Input: Пятого числа каждого месяца оплатить счёт

Normalized: Пятого числа каждого месяца оплатить счёт

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-04T21:00:00Z",
    "precision" : "day",
    "recurrence" : {
      "interval" : 1,
      "monthDay" : 5,
      "unit" : "months",
      "weekdays" : [

      ]
    },
    "title" : "Оплатить счёт"
  },
  "normalizedText" : "Пятого числа каждого месяца оплатить счёт",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-04T21:00:00Z",
  "precision" : "day",
  "recurrence" : {
    "interval" : 1,
    "monthDay" : 5,
    "unit" : "months",
    "weekdays" : [

    ]
  },
  "title" : "Оплатить счёт"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Оплатить счёт","repeatUnit":"months","interval":1,"monthDay":5}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C690140D-F100-4069-837A-894EF6A6025F status=success started=2026-12-03T20:37:22Z finished=2026-12-03T20:37:32Z
json_attempt_id=C690140D-F100-4069-837A-894EF6A6025F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=9901.7 ms
load=0.0 ms prefill=4222.2 ms
first_token=4345.3 ms generation=5495.4 ms total_runtime=9780.5 ms
json_decode=0.6 ms validation=66.3 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=193 output_tokens=23
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:37:22Z rss_mb=664 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T20:37:22Z rss_mb=664 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T20:37:22Z rss_mb=664 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T20:37:26Z rss_mb=650 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T20:37:26Z rss_mb=650 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T20:37:31Z rss_mb=659 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## explicit_calendar_on: PASS

Input: 3 декабря купить молока, добавь в календарь

Normalized: 3 декабря купить молока, добавь в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T21:00:00Z",
    "precision" : "day",
    "title" : "Купить молока"
  },
  "normalizedText" : "3 декабря купить молока, добавь в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T21:00:00Z",
  "precision" : "day",
  "title" : "Купить молока"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Купить молока","month":12,"day":3,"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1252C151-63AB-41E3-8BB9-10832C6987DC status=success started=2026-12-03T20:37:32Z finished=2026-12-03T20:38:02Z
json_attempt_id=1252C151-63AB-41E3-8BB9-10832C6987DC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=30400.6 ms
load=0.0 ms prefill=4319.7 ms
first_token=4795.7 ms generation=25222.7 ms total_runtime=29994.3 ms
json_decode=11.9 ms validation=292.6 ms
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=198 output_tokens=19
resident_mb=660 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:37:32Z rss_mb=660 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T20:37:32Z rss_mb=660 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T20:37:32Z rss_mb=669 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T20:37:36Z rss_mb=660 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T20:37:36Z rss_mb=660 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T20:38:02Z rss_mb=618 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## two_clock_ambiguity: SAFE_REJECTION

Input: Завтра в 10 или в 12 позвонить маме

Normalized: Завтра в 10 или в 12 позвонить маме

Expected:
```json
{
  "errorCodes" : [
    "model_reported_issues",
    "request_incomplete"
  ],
  "normalizedText" : "Завтра в 10 или в 12 позвонить маме",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "request_incomplete", detail: "Alternative source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Позвонить маме","issues":["request_incomplete"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C9CBEFA5-FD8D-488C-93E6-BAF2F18AE43E status=failed started=2026-12-03T20:38:02Z finished=2026-12-03T20:38:20Z
json_attempt_id=C9CBEFA5-FD8D-488C-93E6-BAF2F18AE43E json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=18077.6 ms
load=0.0 ms prefill=9302.7 ms
first_token=9557.4 ms generation=8541.0 ms total_runtime=17978.1 ms
json_decode=1.7 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=203 output_tokens=27
resident_mb=659 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:38:02Z rss_mb=622 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T20:38:02Z rss_mb=623 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T20:38:02Z rss_mb=631 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T20:38:12Z rss_mb=593 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T20:38:12Z rss_mb=593 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T20:38:20Z rss_mb=659 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## zero_relative: SAFE_REJECTION

Input: Через ноль минут выключить плиту

Normalized: Через ноль минут выключить плиту

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Через ноль минут выключить плиту",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "date_invalid", detail: "Invalid relative amount")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Выключить плиту","issues":["date_invalid"]
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=101234D7-4693-4867-8C95-EA357524ADD9 status=failed started=2026-12-03T20:38:20Z finished=2026-12-03T20:38:40Z
json_attempt_id=101234D7-4693-4867-8C95-EA357524ADD9 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=flat-opt-v2 grammar_profile=flat-opt-v3 sampler=greedy
request_total=19745.6 ms
load=0.0 ms prefill=9758.2 ms
first_token=10091.5 ms generation=9488.5 ms total_runtime=19378.7 ms
json_decode=60.0 ms validation=unavailable
system_tokens=127 fixed_prompt_tokens=184 text_budget_tokens=1352 input_limit=1536
input_tokens=195 output_tokens=21
resident_mb=660 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:38:20Z rss_mb=660 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T20:38:20Z rss_mb=660 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T20:38:20Z rss_mb=668 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T20:38:30Z rss_mb=590 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T20:38:30Z rss_mb=590 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T20:38:40Z rss_mb=657 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
