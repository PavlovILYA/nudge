# LLM Lab 2026-12-03T20-38-55Z-CF319885

Contract: typed-v5. Fixed contexts; exact final draft comparison.

Correct: 8/10 (80.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 6 |
| SAFE_REJECTION | 2 |
| FALSE_REJECTION | 2 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 10/10. Runtime mean: 17721.3 ms; median: 16840.7 ms; p95 (nearest rank): 26965.5 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
| every_two_weeks | FALSE_REJECTION |
| every_two_hours | PASS |
| every_three_days | FALSE_REJECTION |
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
attempt_id=1E27ABBF-0CA7-442D-ABF7-B23682D24602 status=success started=2026-12-03T20:38:55Z finished=2026-12-03T20:39:13Z
json_attempt_id=1E27ABBF-0CA7-442D-ABF7-B23682D24602 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=17708.3 ms
load=846.1 ms prefill=8256.2 ms
first_token=9992.2 ms generation=7661.6 ms total_runtime=17565.4 ms
json_decode=1.6 ms validation=62.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=32
resident_mb=741 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T20:38:55Z rss_mb=13 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T20:38:57Z rss_mb=676 footprint_mb=103 available_mb=unavailable | after_context_ready@2026-12-03T20:38:57Z rss_mb=721 footprint_mb=148 available_mb=unavailable | before_prefill@2026-12-03T20:38:57Z rss_mb=721 footprint_mb=148 available_mb=unavailable | after_prefill@2026-12-03T20:39:05Z rss_mb=690 footprint_mb=189 available_mb=unavailable | generation_0@2026-12-03T20:39:05Z rss_mb=690 footprint_mb=189 available_mb=unavailable | after_generation@2026-12-03T20:39:13Z rss_mb=741 footprint_mb=195 available_mb=unavailable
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
attempt_id=00437A52-EC8F-4D74-959B-4B1FA2247F36 status=success started=2026-12-03T20:39:13Z finished=2026-12-03T20:39:30Z
json_attempt_id=00437A52-EC8F-4D74-959B-4B1FA2247F36 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=17219.7 ms
load=0.0 ms prefill=7430.8 ms
first_token=7496.9 ms generation=9662.4 ms total_runtime=17104.9 ms
json_decode=0.6 ms validation=81.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=42
resident_mb=743 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:39:13Z rss_mb=742 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T20:39:13Z rss_mb=742 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T20:39:13Z rss_mb=743 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T20:39:21Z rss_mb=725 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T20:39:21Z rss_mb=725 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T20:39:30Z rss_mb=743 footprint_mb=196 available_mb=unavailable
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
{
 "schedule": {
"type": "after",
"minutes": 10
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=50C1FC50-4449-437C-8085-21E61D3130B2 status=success started=2026-12-03T20:39:30Z finished=2026-12-03T20:39:45Z
json_attempt_id=50C1FC50-4449-437C-8085-21E61D3130B2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=14534.4 ms
load=0.0 ms prefill=8242.1 ms
first_token=8374.0 ms generation=6154.7 ms total_runtime=14445.9 ms
json_decode=0.7 ms validation=58.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:39:30Z rss_mb=744 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T20:39:30Z rss_mb=744 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T20:39:30Z rss_mb=745 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T20:39:39Z rss_mb=710 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T20:39:39Z rss_mb=710 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T20:39:45Z rss_mb=697 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_weeks: FALSE_REJECTION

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
null
```
Error: ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

Differences: Expected draft; rejected with source_temporal_omitted

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "interval",
"unit": "weeks",
"every": 2
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=751D6332-9C33-4EDB-9D9C-EA65A906FE39 status=failed started=2026-12-03T20:39:45Z finished=2026-12-03T20:40:00Z
json_attempt_id=751D6332-9C33-4EDB-9D9C-EA65A906FE39 json_is_current=true
engine=Local LLM stage=semanticValidation code=source_temporal_omitted
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=15470.0 ms
load=0.0 ms prefill=7820.2 ms
first_token=7969.9 ms generation=7472.8 ms total_runtime=15377.1 ms
json_decode=0.5 ms validation=27.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=383 output_tokens=31
resident_mb=709 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:39:45Z rss_mb=698 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T20:39:45Z rss_mb=698 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T20:39:45Z rss_mb=709 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T20:39:53Z rss_mb=683 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T20:39:53Z rss_mb=683 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T20:40:00Z rss_mb=709 footprint_mb=201 available_mb=unavailable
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
{
 "schedule": {
"type": "interval",
"unit": "hours",
"every": 2
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B7B5FA15-2388-4E8C-8EA1-394BB8F5FB00 status=success started=2026-12-03T20:40:00Z finished=2026-12-03T20:40:16Z
json_attempt_id=B7B5FA15-2388-4E8C-8EA1-394BB8F5FB00 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=15276.5 ms
load=0.0 ms prefill=8011.4 ms
first_token=8173.4 ms generation=7140.3 ms total_runtime=15175.1 ms
json_decode=0.6 ms validation=63.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=31
resident_mb=709 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:40:00Z rss_mb=709 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T20:40:00Z rss_mb=709 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T20:40:00Z rss_mb=709 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T20:40:08Z rss_mb=645 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T20:40:08Z rss_mb=645 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T20:40:16Z rss_mb=661 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_three_days: FALSE_REJECTION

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
Error: ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

Differences: Expected draft; rejected with source_temporal_omitted

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "interval",
"unit": "days",
"every": 3
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6D8FF488-CFA9-4613-B07A-24E8AC7BB689 status=failed started=2026-12-03T20:40:16Z finished=2026-12-03T20:40:38Z
json_attempt_id=6D8FF488-CFA9-4613-B07A-24E8AC7BB689 json_is_current=true
engine=Local LLM stage=semanticValidation code=source_temporal_omitted
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=22268.6 ms
load=0.0 ms prefill=14526.8 ms
first_token=14837.3 ms generation=7475.4 ms total_runtime=22139.9 ms
json_decode=15.7 ms validation=58.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=383 output_tokens=31
resident_mb=663 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:40:16Z rss_mb=663 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T20:40:16Z rss_mb=663 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T20:40:16Z rss_mb=673 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T20:40:30Z rss_mb=565 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T20:40:30Z rss_mb=565 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T20:40:38Z rss_mb=658 footprint_mb=203 available_mb=unavailable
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
{
 "schedule": {
"type": "monthly",
"day": 5,
"every": 1
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0556CA7A-F81C-44F2-9C0C-952EEF2835A3 status=success started=2026-12-03T20:40:38Z finished=2026-12-03T20:40:55Z
json_attempt_id=0556CA7A-F81C-44F2-9C0C-952EEF2835A3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=17013.1 ms
load=0.0 ms prefill=7569.8 ms
first_token=7726.3 ms generation=8919.3 ms total_runtime=16576.5 ms
json_decode=0.7 ms validation=407.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=31
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:40:38Z rss_mb=660 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T20:40:38Z rss_mb=660 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T20:40:38Z rss_mb=671 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T20:40:46Z rss_mb=662 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T20:40:46Z rss_mb=662 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T20:40:55Z rss_mb=672 footprint_mb=204 available_mb=unavailable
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
{
 "schedule": {
"type": "once",
"day": "2026-12-03"
},"calendar": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=394C820B-6C17-4ED3-A204-B5156B0F50DB status=success started=2026-12-03T20:40:55Z finished=2026-12-03T20:41:14Z
json_attempt_id=394C820B-6C17-4ED3-A204-B5156B0F50DB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=18314.1 ms
load=0.0 ms prefill=9473.3 ms
first_token=9665.2 ms generation=8648.1 ms total_runtime=18177.9 ms
json_decode=10.7 ms validation=58.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=38
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:40:55Z rss_mb=673 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T20:40:55Z rss_mb=673 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T20:40:55Z rss_mb=673 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T20:41:05Z rss_mb=629 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T20:41:05Z rss_mb=629 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T20:41:14Z rss_mb=671 footprint_mb=204 available_mb=unavailable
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
attempt_id=925A2DF6-AC4F-41D2-B34D-3D66E416601C status=failed started=2026-12-03T20:41:14Z finished=2026-12-03T20:41:41Z
json_attempt_id=925A2DF6-AC4F-41D2-B34D-3D66E416601C json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=27049.8 ms
load=0.0 ms prefill=20638.9 ms
first_token=20829.6 ms generation=6251.7 ms total_runtime=26965.5 ms
json_decode=27.6 ms validation=25.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=385 output_tokens=25
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:41:14Z rss_mb=671 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T20:41:14Z rss_mb=671 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T20:41:14Z rss_mb=671 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T20:41:34Z rss_mb=594 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T20:41:34Z rss_mb=594 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T20:41:41Z rss_mb=658 footprint_mb=205 available_mb=unavailable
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
{"schedule":{"type":"reject","reason":"ambiguous"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A2078649-84F8-4CC2-B902-CE40C34669D1 status=failed started=2026-12-03T20:41:41Z finished=2026-12-03T20:41:55Z
json_attempt_id=A2078649-84F8-4CC2-B902-CE40C34669D1 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v5 sampler=greedy
request_total=13835.6 ms
load=0.0 ms prefill=9425.1 ms
first_token=9688.3 ms generation=4083.0 ms total_runtime=13684.7 ms
json_decode=0.4 ms validation=63.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=377 output_tokens=11
resident_mb=660 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T20:41:41Z rss_mb=660 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T20:41:41Z rss_mb=660 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T20:41:41Z rss_mb=671 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T20:41:50Z rss_mb=639 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T20:41:50Z rss_mb=639 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T20:41:55Z rss_mb=643 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
