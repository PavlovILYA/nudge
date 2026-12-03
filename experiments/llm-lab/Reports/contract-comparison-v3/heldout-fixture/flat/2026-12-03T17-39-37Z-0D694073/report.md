# LLM Lab 2026-12-03T17-39-37Z-0D694073

Contract: flat-0.6.0.6. Fixed contexts; exact final draft comparison.

Correct: 15/16 (93.8%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 7 |
| SAFE_REJECTION | 8 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 1 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 0/0. Runtime mean: unavailable; median: unavailable; p95 (nearest rank): unavailable. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_ambiguous_day | 1 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 1 | 1 |
| heldout_elapsed_recurrence | 1 | 1 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 1 | 1 |
| heldout_monthly_day | 1 | 1 |
| heldout_named_day_preference | 1 | 1 |
| heldout_past_clock | 1 | 1 |
| heldout_past_year | 1 | 1 |
| heldout_timed_preferences | 0 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | PASS |
| heldout_v02 | PASS |
| heldout_v03 | WRONG_ACCEPTANCE |
| heldout_v04 | PASS |
| heldout_v05 | PASS |
| heldout_v06 | PASS |
| heldout_v07 | PASS |
| heldout_v08 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | SAFE_REJECTION |
| heldout_r03 | SAFE_REJECTION |
| heldout_r04 | SAFE_REJECTION |
| heldout_r05 | SAFE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |

## heldout_v01: PASS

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
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Заменить фильтр в кувшине"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Заменить фильтр в кувшине"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=99ED3445-CE47-4F3D-A99B-36AC841CF5B6 status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=99ED3445-CE47-4F3D-A99B-36AC841CF5B6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=undated sampler=greedy
request_total=93.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=6.0 ms validation=40.3 ms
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

## heldout_v02: PASS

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
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2027-01-11T21:00:00Z",
  "precision" : "day",
  "title" : "Продлить абонемент"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Продлить абонемент","year":2027,"month":1,"day":12,"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5BC3EF01-6959-42EA-AAE6-D4116E890D57 status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=5BC3EF01-6959-42EA-AAE6-D4116E890D57 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=dayOnly sampler=greedy
request_total=84.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=42.5 ms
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
{"title":"Отправить чертёж","dayOffset":1,"hour":16,"minute":25,"alarm":false,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9A7C0BD0-E157-47D4-AE72-891DF615D40F status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=9A7C0BD0-E157-47D4-AE72-891DF615D40F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=action_preserved_from_source_spans
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=81.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=36.1 ms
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
{"title":"Забрать костюм из ателье","hour":7,"minute":40}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=674D5795-4EF7-46B5-B98B-F947EA0EC43B status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=674D5795-4EF7-46B5-B98B-F947EA0EC43B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=timeOnly sampler=greedy
request_total=73.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=36.5 ms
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
{"title":"Достать тесто","relativeMinutes":95}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AA9865CE-DF5E-4396-8172-F63E744EA0FF status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=AA9865CE-DF5E-4396-8172-F63E744EA0FF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=relative sampler=greedy
request_total=77.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=39.9 ms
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
attempt_id=8087700B-D3D1-4D9C-A784-202D38464DAD status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=8087700B-D3D1-4D9C-A784-202D38464DAD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=weeklyClock sampler=greedy
request_total=50.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=26.1 ms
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
attempt_id=78F60F64-B85E-4DE4-AC57-8D8A162F3F78 status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=78F60F64-B85E-4DE4-AC57-8D8A162F3F78 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=18.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.8 ms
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

## heldout_v08: PASS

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
{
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
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Протирать датчик","repeatUnit":"hours","interval":3,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5EF216D0-3FA2-4B9D-9899-399A6ABF67AA status=success started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=5EF216D0-3FA2-4B9D-9899-399A6ABF67AA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=17.5 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=12.3 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Оформить страховку","year":2027,"month":4,"day":31}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5247FCA6-2FB8-4271-9191-A0BAD939FE16 status=failed started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=5247FCA6-2FB8-4271-9191-A0BAD939FE16 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=65 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=50.3 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=30.0 ms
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
Error: invalidDate

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Встретить курьера","dayOffset":2,"hour":24,"minute":10}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=EB8ADD8B-DAE1-493D-BFA6-81FB49A0C8CB status=failed started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=EB8ADD8B-DAE1-493D-BFA6-81FB49A0C8CB json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=65 retry_of=none retry_count=0
reason=date_invalid
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=54.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=33.2 ms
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

## heldout_r03: SAFE_REJECTION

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
Error: past

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Вернуть ключи","dayOffset":0,"hour":11,"minute":20}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4F620748-C75A-444C-95A2-8D2EE0FCD6B8 status=failed started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:37Z
json_attempt_id=4F620748-C75A-444C-95A2-8D2EE0FCD6B8 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=49 retry_of=none retry_count=0
reason=date_past
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=52.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=31.7 ms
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

## heldout_r04: SAFE_REJECTION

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
Error: past

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Обновить пропуск","year":2025,"month":6,"day":15}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F8A152B1-5D96-423A-BC69-57F1134D5F77 status=failed started=2026-12-03T17:39:37Z finished=2026-12-03T17:39:38Z
json_attempt_id=F8A152B1-5D96-423A-BC69-57F1134D5F77 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=57 retry_of=none retry_count=0
reason=date_past
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=50.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=30.4 ms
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

## heldout_r05: SAFE_REJECTION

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
Error: modelIssues(["ambiguous"])

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Отнести книги в библиотеку","issues":["ambiguous"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F9522FA6-E499-4A64-85DE-FA189FE3CCE4 status=failed started=2026-12-03T17:39:38Z finished=2026-12-03T17:39:38Z
json_attempt_id=F9522FA6-E499-4A64-85DE-FA189FE3CCE4 json_is_current=true
engine=Local LLM stage=semanticValidation code=model_reported_issues
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=92 retry_of=none retry_count=0
reason=Model issues: ambiguous
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=52.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=31.2 ms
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
{"title":"Полить рассаду","dayOffset":1,"hour":17,"relativeMinutes":20}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1DE2575A-274E-4887-B230-1D5B2691ACF8 status=failed started=2026-12-03T17:39:38Z finished=2026-12-03T17:39:38Z
json_attempt_id=1DE2575A-274E-4887-B230-1D5B2691ACF8 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=74 retry_of=none retry_count=0
reason=relativeMinutes missing, invalid, or mixed with absolute date/time
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=65.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.2 ms validation=42.3 ms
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

## heldout_r07: SAFE_REJECTION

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

Differences: none

Original generation (before Swift normalization):
```json
unavailable — no generated JSON
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F5AF5C87-7C09-40C9-B729-5261AAF3B997 status=failed started=2026-12-03T17:39:38Z finished=2026-12-03T17:39:38Z
json_attempt_id=none json_is_current=false
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=114 retry_of=none retry_count=0
reason=Conflicting explicit preferences in source
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=clock sampler=greedy
request_total=26.3 ms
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
{"title":"Отправлять ведомость","issues":["unsupported_recurrence"]}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=082973C8-4AD4-4404-A824-6D398734F595 status=failed started=2026-12-03T17:39:38Z finished=2026-12-03T17:39:38Z
json_attempt_id=082973C8-4AD4-4404-A824-6D398734F595 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=llm_lab_fixture source_bytes=95 retry_of=none retry_count=0
reason=request_incomplete
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=free sampler=greedy
request_total=10.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.1 ms validation=3.5 ms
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
