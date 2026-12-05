# LLM Lab 2026-12-03T20-42-08Z-BCFB865B

Contract: spans-v5. Fixed contexts; exact final draft comparison.

Correct: 8/10 (80.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 2 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 2 |

Native measured attempts (including failures): 10/10. Runtime mean: 30582.4 ms; median: 17958.1 ms; p95 (nearest rank): 73758.5 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_weekday_set | 1 | 1 |
| invalid | 1 | 1 |
| preferences | 1 | 1 |
| relative | 1 | 1 |
| repeat | 2 | 4 |

## Cases

| Case | Classification |
|---|---|
| heldout_v07 | PASS |
| heldout_v06 | PASS |
| relative_ten_words | PASS |
| every_two_weeks | PASS |
| every_two_hours | RUNTIME_FAILURE |
| every_three_days | RUNTIME_FAILURE |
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
{"repeatText":"17 числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F7B209E0-4F17-4DF4-9B82-2CAF1130CC01 status=success started=2026-12-03T20:42:08Z finished=2026-12-03T20:42:22Z
json_attempt_id=F7B209E0-4F17-4DF4-9B82-2CAF1130CC01 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=14166.5 ms
load=1454.1 ms prefill=8096.1 ms
first_token=10715.8 ms generation=2821.2 ms total_runtime=13401.4 ms
json_decode=2.2 ms validation=667.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=10
resident_mb=735 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T20:42:08Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T20:42:11Z rss_mb=673 footprint_mb=92 available_mb=unavailable | after_context_ready@2026-12-03T20:42:11Z rss_mb=719 footprint_mb=137 available_mb=unavailable | before_prefill@2026-12-03T20:42:11Z rss_mb=719 footprint_mb=137 available_mb=unavailable | after_prefill@2026-12-03T20:42:19Z rss_mb=694 footprint_mb=185 available_mb=unavailable | generation_0@2026-12-03T20:42:19Z rss_mb=694 footprint_mb=185 available_mb=unavailable | after_generation@2026-12-03T20:42:22Z rss_mb=735 footprint_mb=190 available_mb=unavailable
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
attempt_id=9D53B94B-CBB1-4F22-97C1-ACDF88B329F9 status=success started=2026-12-03T20:42:22Z finished=2026-12-03T20:42:35Z
json_attempt_id=9D53B94B-CBB1-4F22-97C1-ACDF88B329F9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=12982.1 ms
load=0.0 ms prefill=7672.6 ms
first_token=7796.2 ms generation=5088.7 ms total_runtime=12805.3 ms
json_decode=0.4 ms validation=123.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=22
resident_mb=709 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:42:22Z rss_mb=709 footprint_mb=191 available_mb=unavailable | after_context_ready@2026-12-03T20:42:22Z rss_mb=709 footprint_mb=191 available_mb=unavailable | before_prefill@2026-12-03T20:42:22Z rss_mb=710 footprint_mb=191 available_mb=unavailable | after_prefill@2026-12-03T20:42:30Z rss_mb=646 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T20:42:30Z rss_mb=646 footprint_mb=189 available_mb=unavailable | after_generation@2026-12-03T20:42:35Z rss_mb=699 footprint_mb=192 available_mb=unavailable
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
{"dateText":"через десять минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3429F807-11EC-438A-A5B6-64BDBD5FAD62 status=success started=2026-12-03T20:42:35Z finished=2026-12-03T20:42:46Z
json_attempt_id=3429F807-11EC-438A-A5B6-64BDBD5FAD62 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=10964.0 ms
load=0.0 ms prefill=7869.2 ms
first_token=8086.9 ms generation=2946.9 ms total_runtime=10896.6 ms
json_decode=0.5 ms validation=30.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=9
resident_mb=705 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:42:35Z rss_mb=700 footprint_mb=193 available_mb=unavailable | after_context_ready@2026-12-03T20:42:35Z rss_mb=700 footprint_mb=193 available_mb=unavailable | before_prefill@2026-12-03T20:42:36Z rss_mb=706 footprint_mb=193 available_mb=unavailable | after_prefill@2026-12-03T20:42:43Z rss_mb=689 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T20:42:43Z rss_mb=689 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T20:42:46Z rss_mb=705 footprint_mb=194 available_mb=unavailable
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
{"timeText":"в 15:00","repeatText":"Каждые 2 недели"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4DBECA1E-D4CC-491E-88CF-666784E7414F status=success started=2026-12-03T20:42:46Z finished=2026-12-03T20:43:02Z
json_attempt_id=4DBECA1E-D4CC-491E-88CF-666784E7414F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=15799.9 ms
load=0.0 ms prefill=8883.8 ms
first_token=9161.9 ms generation=6737.7 ms total_runtime=15715.4 ms
json_decode=2.4 ms validation=65.1 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=254 output_tokens=22
resident_mb=706 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:42:46Z rss_mb=706 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T20:42:46Z rss_mb=706 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T20:42:46Z rss_mb=706 footprint_mb=194 available_mb=unavailable | after_prefill@2026-12-03T20:42:55Z rss_mb=600 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T20:42:55Z rss_mb=600 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T20:43:02Z rss_mb=656 footprint_mb=194 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_hours: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{"repeatText":"Ка
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FC325DC8-D7B3-452D-98FC-13DA448D30E8 status=failed started=2026-12-03T20:43:02Z finished=2026-12-03T20:44:16Z
json_attempt_id=FC325DC8-D7B3-452D-98FC-13DA448D30E8 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=73842.4 ms
load=0.0 ms prefill=9441.3 ms
first_token=10549.8 ms generation=58076.2 ms total_runtime=73758.5 ms
json_decode=unavailable validation=unavailable
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=5
resident_mb=657 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T20:43:02Z rss_mb=657 footprint_mb=194 available_mb=unavailable | after_context_ready@2026-12-03T20:43:02Z rss_mb=657 footprint_mb=194 available_mb=unavailable | before_prefill@2026-12-03T20:43:03Z rss_mb=640 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T20:43:13Z rss_mb=592 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T20:43:13Z rss_mb=592 footprint_mb=192 available_mb=unavailable | failed_native_operation@2026-12-03T20:44:13Z rss_mb=62 footprint_mb=195 available_mb=unavailable | after_unload@2026-12-03T20:44:16Z rss_mb=54 footprint_mb=59 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_three_days: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{"timeText":"в 09:00","repeatText
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E06B6353-4714-439C-9616-FED80DF9F8EA status=failed started=2026-12-03T20:44:17Z finished=2026-12-03T20:45:28Z
json_attempt_id=E06B6353-4714-439C-9616-FED80DF9F8EA json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=71600.0 ms
load=4785.8 ms prefill=9592.8 ms
first_token=15134.0 ms generation=55038.1 ms total_runtime=71440.1 ms
json_decode=unavailable validation=unavailable
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=254 output_tokens=14
resident_mb=632 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T20:44:17Z rss_mb=49 footprint_mb=59 available_mb=unavailable | after_weights_load@2026-12-03T20:44:21Z rss_mb=579 footprint_mb=108 available_mb=unavailable | after_context_ready@2026-12-03T20:44:22Z rss_mb=632 footprint_mb=160 available_mb=unavailable | before_prefill@2026-12-03T20:44:22Z rss_mb=633 footprint_mb=160 available_mb=unavailable | after_prefill@2026-12-03T20:44:31Z rss_mb=610 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T20:44:31Z rss_mb=610 footprint_mb=198 available_mb=unavailable | failed_native_operation@2026-12-03T20:45:27Z rss_mb=410 footprint_mb=204 available_mb=unavailable | after_unload@2026-12-03T20:45:28Z rss_mb=59 footprint_mb=67 available_mb=unavailable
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
{"repeatText":"Пятого числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D08F5C87-200A-4012-BDC0-B25E2AB706D0 status=success started=2026-12-03T20:45:29Z finished=2026-12-03T20:46:00Z
json_attempt_id=D08F5C87-200A-4012-BDC0-B25E2AB706D0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=31957.6 ms
load=11100.2 ms prefill=8492.4 ms
first_token=20024.1 ms generation=11221.4 ms total_runtime=30970.4 ms
json_decode=163.2 ms validation=458.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=11
resident_mb=650 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T20:45:29Z rss_mb=61 footprint_mb=67 available_mb=unavailable | after_weights_load@2026-12-03T20:45:40Z rss_mb=364 footprint_mb=114 available_mb=unavailable | after_context_ready@2026-12-03T20:45:40Z rss_mb=408 footprint_mb=167 available_mb=unavailable | before_prefill@2026-12-03T20:45:40Z rss_mb=418 footprint_mb=167 available_mb=unavailable | after_prefill@2026-12-03T20:45:49Z rss_mb=645 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T20:45:49Z rss_mb=645 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T20:46:00Z rss_mb=650 footprint_mb=208 available_mb=unavailable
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
{"dateText":"3 декабря","preferenceText":"добавь в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F3221B22-ABA5-4499-B248-16B3CFF92316 status=success started=2026-12-03T20:46:01Z finished=2026-12-03T20:46:21Z
json_attempt_id=F3221B22-ABA5-4499-B248-16B3CFF92316 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=20494.7 ms
load=0.0 ms prefill=8774.3 ms
first_token=9414.2 ms generation=11179.0 ms total_runtime=20200.8 ms
json_decode=44.9 ms validation=217.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=21
resident_mb=653 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:46:01Z rss_mb=652 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T20:46:01Z rss_mb=652 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T20:46:01Z rss_mb=661 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T20:46:09Z rss_mb=613 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T20:46:09Z rss_mb=613 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T20:46:21Z rss_mb=653 footprint_mb=209 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 10 или в 12"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FBA9D1EF-1CC5-482C-82CA-0AD28E1E2A72 status=failed started=2026-12-03T20:46:21Z finished=2026-12-03T20:47:06Z
json_attempt_id=FBA9D1EF-1CC5-482C-82CA-0AD28E1E2A72 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=44740.5 ms
load=0.0 ms prefill=6102.3 ms
first_token=6659.3 ms generation=38043.9 ms total_runtime=44584.1 ms
json_decode=50.0 ms validation=71.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=256 output_tokens=21
resident_mb=655 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:46:21Z rss_mb=655 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T20:46:21Z rss_mb=655 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T20:46:21Z rss_mb=664 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T20:46:28Z rss_mb=641 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T20:46:28Z rss_mb=641 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T20:47:06Z rss_mb=618 footprint_mb=210 available_mb=unavailable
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
{"dateText":"Через ноль минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A0DDD748-B625-462D-B1A6-F3DB3F3C366F status=failed started=2026-12-03T20:47:06Z finished=2026-12-03T20:47:18Z
json_attempt_id=A0DDD748-B625-462D-B1A6-F3DB3F3C366F json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=12168.0 ms
load=0.0 ms prefill=6983.9 ms
first_token=7379.9 ms generation=4839.6 ms total_runtime=12051.6 ms
json_decode=0.4 ms validation=61.1 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=248 output_tokens=10
resident_mb=668 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:47:06Z rss_mb=620 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T20:47:06Z rss_mb=620 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T20:47:06Z rss_mb=629 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T20:47:13Z rss_mb=650 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T20:47:13Z rss_mb=650 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T20:47:18Z rss_mb=668 footprint_mb=210 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
