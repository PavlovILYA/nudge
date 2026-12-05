# LLM Lab 2026-12-03T17-39-39Z-25BD3EB0

Contract: typed-v3. Fixed contexts; exact final draft comparison.

Correct: 16/16 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 8 |
| SAFE_REJECTION | 8 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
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
| heldout_timed_preferences | 1 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 1 | 1 |
| heldout_weekday_set | 1 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | PASS |
| heldout_v02 | PASS |
| heldout_v03 | PASS |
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
{"title":"Заменить фильтр в кувшине","schedule":{"type":"none"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7ECAE299-3A82-4FB6-84DE-E4E666931E3D status=success started=2026-12-03T17:39:39Z finished=2026-12-03T17:39:39Z
json_attempt_id=7ECAE299-3A82-4FB6-84DE-E4E666931E3D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=51.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.8 ms validation=13.0 ms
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
{"title":"Продлить абонемент","schedule":{"type":"once","day":"2027-01-12"},"calendar":true}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7605A1F4-C3D5-4246-8DA4-0D60146F6E52 status=success started=2026-12-03T17:39:39Z finished=2026-12-03T17:39:39Z
json_attempt_id=7605A1F4-C3D5-4246-8DA4-0D60146F6E52 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.7 ms validation=7.2 ms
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
{"title":"Отправить чертёж","schedule":{"type":"once","day":"tomorrow","time":"16:25"},"alarm":false,"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0F8302DD-F9A3-4445-BFCC-5CC87CDA0EA0 status=success started=2026-12-03T17:39:39Z finished=2026-12-03T17:39:40Z
json_attempt_id=0F8302DD-F9A3-4445-BFCC-5CC87CDA0EA0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.1 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.7 ms validation=9.8 ms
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
{"title":"Забрать костюм из ателье","schedule":{"type":"once","time":"07:40"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=16DB9591-5C3D-44CA-8C69-5AC3AF14AB86 status=success started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=16DB9591-5C3D-44CA-8C69-5AC3AF14AB86 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=24.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.1 ms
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
{"title":"Достать тесто","schedule":{"type":"after","minutes":95}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=230ED4B8-0251-4FD4-9FCF-21265DE738AD status=success started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=230ED4B8-0251-4FD4-9FCF-21265DE738AD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=30.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=12.1 ms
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
{"title":"Разбирать архив","schedule":{"type":"weekly","days":["thursday","saturday"],"time":"19:15"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=33291624-3311-40CE-969F-8706789B9718 status=success started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=33291624-3311-40CE-969F-8706789B9718 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=28.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.6 ms validation=15.0 ms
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
{"title":"Передавать показания воды","schedule":{"type":"monthly","day":17,"every":1}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3CAA9038-6DF6-40E3-988B-BC1051BDCEBA status=success started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=3CAA9038-6DF6-40E3-988B-BC1051BDCEBA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=26.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=10.7 ms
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
{"title":"Протирать датчик","schedule":{"type":"interval","unit":"hours","every":3},"calendar":false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4A1667F1-0D8F-49B1-B11D-D82B72782A48 status=success started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=4A1667F1-0D8F-49B1-B11D-D82B72782A48 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=29.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=13.6 ms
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
Error: ContractError(code: "date_invalid", detail: "Impossible calendar date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Оформить страховку","schedule":{"type":"once","day":"2027-04-31"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D07C21FA-CAF5-4DC4-BC24-B50FAB3ADFB1 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=D07C21FA-CAF5-4DC4-BC24-B50FAB3ADFB1 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19.6 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=8.7 ms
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
Error: ContractError(code: "date_invalid", detail: "Invalid HH:mm")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Встретить курьера","schedule":{"type":"once","day":"day_after_tomorrow","time":"24:10"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=70765755-E2CF-4D60-B170-84BA367124B0 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=70765755-E2CF-4D60-B170-84BA367124B0 json_is_current=true
engine=Local LLM stage=jsonDecoding code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=11.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=unavailable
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
Error: ContractError(code: "date_past", detail: "Past requested date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Вернуть ключи","schedule":{"type":"once","day":"today","time":"11:20"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=272EB5CC-B08E-417F-8A37-7DBA9F5D48B7 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=272EB5CC-B08E-417F-8A37-7DBA9F5D48B7 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.5 ms validation=8.6 ms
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
Error: ContractError(code: "date_past", detail: "Past requested date")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Обновить пропуск","schedule":{"type":"once","day":"2025-06-15"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8574EFF2-9C68-4FB1-A966-2CE57E6AF7BE status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=8574EFF2-9C68-4FB1-A966-2CE57E6AF7BE json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20.8 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=10.1 ms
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
Error: ContractError(code: "request_incomplete", detail: "Model rejection: ambiguous")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Отнести книги в библиотеку","schedule":{"type":"reject","reason":"ambiguous"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D6388ED6-6647-4901-B7A9-2B6618E87D78 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=D6388ED6-6647-4901-B7A9-2B6618E87D78 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23.2 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=11.6 ms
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
Error: ContractError(code: "parameters_conflict", detail: "Model rejection: conflict")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Полить рассаду","schedule":{"type":"reject","reason":"conflict"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9A739A98-C36A-4F03-B3F3-3F1BE8B5B7D2 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=9A739A98-C36A-4F03-B3F3-3F1BE8B5B7D2 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21.7 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=7.2 ms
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
Error: ContractError(code: "parameters_conflict", detail: "Conflicting preferences")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Проверить насос","schedule":{"type":"reject","reason":"conflict"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C13F10FB-0CBC-450D-8A07-58457F73F636 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=C13F10FB-0CBC-450D-8A07-58457F73F636 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=14.4 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.4 ms validation=0.2 ms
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
Error: ContractError(code: "request_incomplete", detail: "Model rejection: unsupported")

Differences: none

Original generation (before Swift normalization):
```json
{"title":"Отправлять ведомость","schedule":{"type":"reject","reason":"unsupported"}}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B72BD2A2-E7DC-4926-9D8E-21E57917F763 status=failed started=2026-12-03T17:39:40Z finished=2026-12-03T17:39:40Z
json_attempt_id=B72BD2A2-E7DC-4926-9D8E-21E57917F763 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=31.0 ms
load=unavailable prefill=unavailable
first_token=unavailable generation=unavailable total_runtime=unavailable
json_decode=0.3 ms validation=12.9 ms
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
