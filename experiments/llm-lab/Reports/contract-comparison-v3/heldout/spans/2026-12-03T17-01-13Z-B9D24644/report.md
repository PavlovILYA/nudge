# LLM Lab 2026-12-03T17-01-13Z-B9D24644

Contract: spans-v3. Fixed contexts; exact final draft comparison.

Correct: 7/16 (43.8%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 3 |
| SAFE_REJECTION | 4 |
| FALSE_REJECTION | 9 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 16/16. Runtime mean: 17654.4 ms; median: 18014.5 ms; p95 (nearest rank): 22014.2 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| heldout_ambiguous_day | 0 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 1 | 1 |
| heldout_elapsed | 0 | 1 |
| heldout_elapsed_recurrence | 1 | 1 |
| heldout_impossible_date | 1 | 1 |
| heldout_invalid_clock | 0 | 1 |
| heldout_monthly_day | 0 | 1 |
| heldout_named_day_preference | 0 | 1 |
| heldout_past_clock | 0 | 1 |
| heldout_past_year | 1 | 1 |
| heldout_timed_preferences | 0 | 1 |
| heldout_undated | 1 | 1 |
| heldout_unsupported_recurrence | 0 | 1 |
| heldout_weekday_set | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| heldout_v01 | PASS |
| heldout_v02 | FALSE_REJECTION |
| heldout_v03 | FALSE_REJECTION |
| heldout_v04 | PASS |
| heldout_v05 | FALSE_REJECTION |
| heldout_v06 | FALSE_REJECTION |
| heldout_v07 | FALSE_REJECTION |
| heldout_v08 | PASS |
| heldout_r01 | SAFE_REJECTION |
| heldout_r02 | FALSE_REJECTION |
| heldout_r03 | FALSE_REJECTION |
| heldout_r04 | SAFE_REJECTION |
| heldout_r05 | FALSE_REJECTION |
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | FALSE_REJECTION |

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
{
 "actionText": "Заменить фильтр в кувшине"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BB276582-2DD2-4BBA-A96D-594A38DF87E9 status=success started=2026-12-03T17:01:13Z finished=2026-12-03T17:01:26Z
json_attempt_id=BB276582-2DD2-4BBA-A96D-594A38DF87E9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12753.2 ms
load=650.9 ms prefill=7825.1 ms
first_token=8844.9 ms generation=3940.8 ms total_runtime=12705.3 ms
json_decode=1.4 ms validation=20.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=505 output_tokens=19
resident_mb=806 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T17:01:13Z rss_mb=12 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T17:01:14Z rss_mb=676 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T17:01:14Z rss_mb=721 footprint_mb=141 available_mb=unavailable | before_prefill@2026-12-03T17:01:14Z rss_mb=722 footprint_mb=141 available_mb=unavailable | after_prefill@2026-12-03T17:01:22Z rss_mb=758 footprint_mb=179 available_mb=unavailable | generation_0@2026-12-03T17:01:22Z rss_mb=758 footprint_mb=179 available_mb=unavailable | after_generation@2026-12-03T17:01:26Z rss_mb=806 footprint_mb=189 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v02: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Поставь будильник",
 "dateText": "12 января 2027 года",
 "preferenceText": "добавь в календарь"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0A7ACDCC-77B3-4033-B6D5-53E605F189F1 status=failed started=2026-12-03T17:01:26Z finished=2026-12-03T17:01:44Z
json_attempt_id=0A7ACDCC-77B3-4033-B6D5-53E605F189F1 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18455.5 ms
load=0.0 ms prefill=8456.4 ms
first_token=8546.6 ms generation=9955.7 ms total_runtime=18434.9 ms
json_decode=1.3 ms validation=8.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=520 output_tokens=52
resident_mb=805 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:01:26Z rss_mb=805 footprint_mb=188 available_mb=unavailable | after_context_ready@2026-12-03T17:01:26Z rss_mb=805 footprint_mb=188 available_mb=unavailable | before_prefill@2026-12-03T17:01:26Z rss_mb=805 footprint_mb=188 available_mb=unavailable | after_prefill@2026-12-03T17:01:34Z rss_mb=764 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T17:01:34Z rss_mb=764 footprint_mb=187 available_mb=unavailable | after_generation@2026-12-03T17:01:44Z rss_mb=708 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v03: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "оставить чертёж",
 "dateText": "Завтра",
 "timeText": "в 16:25",
 "preferenceText": "без будильника и без календаря"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1827B839-EE66-4D49-A665-9EC4054EEA86 status=failed started=2026-12-03T17:01:44Z finished=2026-12-03T17:02:05Z
json_attempt_id=1827B839-EE66-4D49-A665-9EC4054EEA86 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=20775.0 ms
load=0.0 ms prefill=8687.4 ms
first_token=8831.6 ms generation=12035.3 ms total_runtime=20760.4 ms
json_decode=0.3 ms validation=3.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=522 output_tokens=61
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:01:44Z rss_mb=707 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:01:44Z rss_mb=707 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:01:44Z rss_mb=718 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:01:53Z rss_mb=681 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:01:53Z rss_mb=681 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:02:05Z rss_mb=721 footprint_mb=199 available_mb=unavailable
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
{
 "actionText": "Забрать костюм из ателье",
 "timeText": "В 07:40"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6BA13537-EA83-403F-95EA-8BD9BB25F705 status=success started=2026-12-03T17:02:05Z finished=2026-12-03T17:02:21Z
json_attempt_id=6BA13537-EA83-403F-95EA-8BD9BB25F705 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15625.8 ms
load=0.0 ms prefill=7850.6 ms
first_token=7932.7 ms generation=7730.2 ms total_runtime=15594.2 ms
json_decode=0.3 ms validation=20.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=34
resident_mb=722 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:02:05Z rss_mb=719 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T17:02:05Z rss_mb=719 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T17:02:05Z rss_mb=720 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T17:02:13Z rss_mb=698 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:02:13Z rss_mb=698 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:02:21Z rss_mb=722 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v05: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Через 95 минут достать тесто",
 "dateText": "Через 95 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=23BB8758-088D-4D7D-905A-5148F84C3F44 status=failed started=2026-12-03T17:02:21Z finished=2026-12-03T17:02:36Z
json_attempt_id=23BB8758-088D-4D7D-905A-5148F84C3F44 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15511.6 ms
load=0.0 ms prefill=7976.1 ms
first_token=8082.2 ms generation=7496.3 ms total_runtime=15498.5 ms
json_decode=0.3 ms validation=2.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=34
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:02:21Z rss_mb=720 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T17:02:21Z rss_mb=720 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T17:02:21Z rss_mb=720 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T17:02:29Z rss_mb=693 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T17:02:29Z rss_mb=693 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T17:02:36Z rss_mb=720 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_v06: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "разбирать архив",
 "timeText": "19:15",
 "repeatText": "Каждый четверг и субботу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C437BB8A-DCD4-45C2-9D3D-A10A598C8668 status=failed started=2026-12-03T17:02:36Z finished=2026-12-03T17:02:54Z
json_attempt_id=C437BB8A-DCD4-45C2-9D3D-A10A598C8668 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18090.0 ms
load=0.0 ms prefill=8323.8 ms
first_token=8455.6 ms generation=9715.8 ms total_runtime=18072.4 ms
json_decode=0.3 ms validation=4.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=514 output_tokens=42
resident_mb=718 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:02:36Z rss_mb=718 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:02:36Z rss_mb=718 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:02:36Z rss_mb=719 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:02:45Z rss_mb=688 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T17:02:45Z rss_mb=688 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T17:02:54Z rss_mb=682 footprint_mb=203 available_mb=unavailable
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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "17 числа каждого месяца передавать показания воды",
 "repeatText": "17 числа каждого месяца"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CBF64BFF-E97A-4878-91F3-EA3CDC47ACE9 status=failed started=2026-12-03T17:02:54Z finished=2026-12-03T17:03:10Z
json_attempt_id=CBF64BFF-E97A-4878-91F3-EA3CDC47ACE9 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15810.2 ms
load=0.0 ms prefill=8393.3 ms
first_token=8496.8 ms generation=7365.7 ms total_runtime=15795.4 ms
json_decode=0.3 ms validation=2.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=33
resident_mb=681 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:02:54Z rss_mb=681 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:02:54Z rss_mb=681 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:02:54Z rss_mb=682 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:03:03Z rss_mb=664 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:03:03Z rss_mb=664 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:03:10Z rss_mb=671 footprint_mb=205 available_mb=unavailable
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
{
 "actionText": "Протирать датчик",
 "repeatText": "Каждые 3 часа",
 "preferenceText": "без календаря"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A33B89C6-196C-4393-85C7-C8A4CC894DDF status=success started=2026-12-03T17:03:10Z finished=2026-12-03T17:03:27Z
json_attempt_id=A33B89C6-196C-4393-85C7-C8A4CC894DDF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17257.6 ms
load=0.0 ms prefill=8599.2 ms
first_token=8685.7 ms generation=8574.1 ms total_runtime=17190.4 ms
json_decode=0.3 ms validation=53.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=513 output_tokens=44
resident_mb=684 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:03:10Z rss_mb=670 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:03:10Z rss_mb=670 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:03:10Z rss_mb=670 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:03:19Z rss_mb=664 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:03:19Z rss_mb=664 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:03:27Z rss_mb=684 footprint_mb=203 available_mb=unavailable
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
 "actionText": "оформить страховку",
 "dateText": "31 апреля 2027 года"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C391625F-1E16-4A2C-A0C5-6D4F84CF6C43 status=failed started=2026-12-03T17:03:27Z finished=2026-12-03T17:03:42Z
json_attempt_id=C391625F-1E16-4A2C-A0C5-6D4F84CF6C43 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15151.0 ms
load=0.0 ms prefill=8625.9 ms
first_token=8734.3 ms generation=6471.2 ms total_runtime=15126.3 ms
json_decode=0.2 ms validation=13.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=33
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:03:27Z rss_mb=682 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:03:27Z rss_mb=682 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:03:27Z rss_mb=682 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:03:36Z rss_mb=654 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:03:36Z rss_mb=654 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:03:42Z rss_mb=685 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r02: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected rejection; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Послезавтра в 24:10 встретит курьера",
 "dateText": "Послезавтра",
 "timeText": "в 24:10"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CDEBF7F9-831E-47F5-A14B-3D7D74D61D76 status=failed started=2026-12-03T17:03:42Z finished=2026-12-03T17:04:01Z
json_attempt_id=CDEBF7F9-831E-47F5-A14B-3D7D74D61D76 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18589.3 ms
load=0.0 ms prefill=7766.0 ms
first_token=7858.2 ms generation=10787.1 ms total_runtime=18573.9 ms
json_decode=0.3 ms validation=3.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=54
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:03:43Z rss_mb=684 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:03:43Z rss_mb=684 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:03:43Z rss_mb=684 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:03:50Z rss_mb=657 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:03:50Z rss_mb=657 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:04:01Z rss_mb=686 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r03: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected rejection; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Сегодня в 11:20 вернуть ключи",
 "dateText": "Сегодня",
 "timeText": "в 11:20"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8808D5F1-A60B-4CEF-82E3-CB58EDEE079A status=failed started=2026-12-03T17:04:01Z finished=2026-12-03T17:04:21Z
json_attempt_id=8808D5F1-A60B-4CEF-82E3-CB58EDEE079A json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=19381.7 ms
load=0.0 ms prefill=8257.3 ms
first_token=8353.7 ms generation=11080.6 ms total_runtime=19366.6 ms
json_decode=0.5 ms validation=3.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=47
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:04:01Z rss_mb=685 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:04:01Z rss_mb=685 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:04:01Z rss_mb=685 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:04:09Z rss_mb=665 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:04:09Z rss_mb=665 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:04:20Z rss_mb=679 footprint_mb=207 available_mb=unavailable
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
{
 "actionText": "обновить пропуск",
 "dateText": "15 июня 2025 года"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=88E8824F-94B3-4339-96C4-5174FA1F5A44 status=failed started=2026-12-03T17:04:21Z finished=2026-12-03T17:04:38Z
json_attempt_id=88E8824F-94B3-4339-96C4-5174FA1F5A44 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17665.1 ms
load=0.0 ms prefill=9293.6 ms
first_token=9409.3 ms generation=8309.6 ms total_runtime=17638.7 ms
json_decode=0.3 ms validation=15.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=33
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:04:21Z rss_mb=678 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:04:21Z rss_mb=678 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:04:21Z rss_mb=679 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:04:30Z rss_mb=658 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:04:30Z rss_mb=658 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:04:38Z rss_mb=687 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r05: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected rejection; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Завтра или послезавтра отнести книги в библиотеку",
 "dateText": "Завтра или послезавтра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=EF3E2FD6-68A3-4C2C-BE90-22874806E0CF status=failed started=2026-12-03T17:04:38Z finished=2026-12-03T17:04:58Z
json_attempt_id=EF3E2FD6-68A3-4C2C-BE90-22874806E0CF json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=19477.4 ms
load=0.0 ms prefill=8632.6 ms
first_token=8766.3 ms generation=10779.8 ms total_runtime=19456.1 ms
json_decode=0.4 ms validation=2.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=40
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:04:38Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:04:38Z rss_mb=685 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:04:38Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:04:47Z rss_mb=666 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:04:47Z rss_mb=666 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:04:58Z rss_mb=644 footprint_mb=206 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Competing date spans")

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "полить рассаду",
 "dateText": "Через 20 минут завтра",
 "timeText": "в 17:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=509CE5B6-03DB-4FA0-BE98-E21771A8D366 status=failed started=2026-12-03T17:04:58Z finished=2026-12-03T17:05:16Z
json_attempt_id=509CE5B6-03DB-4FA0-BE98-E21771A8D366 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18000.4 ms
load=0.0 ms prefill=8991.6 ms
first_token=9115.7 ms generation=8920.4 ms total_runtime=17956.6 ms
json_decode=0.4 ms validation=32.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=515 output_tokens=44
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:04:58Z rss_mb=642 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T17:04:58Z rss_mb=642 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T17:04:58Z rss_mb=653 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T17:05:07Z rss_mb=658 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:05:07Z rss_mb=658 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:05:16Z rss_mb=687 footprint_mb=205 available_mb=unavailable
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
{
 "actionText": "проверить насос",
 "dateText": "Завтра",
 "timeText": "в 15:10",
 "preferenceText": "без будильника и включи будильник"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=69FA7E89-7779-4BB5-8249-B2C431D09F7C status=failed started=2026-12-03T17:05:16Z finished=2026-12-03T17:05:38Z
json_attempt_id=69FA7E89-7779-4BB5-8249-B2C431D09F7C json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=22059.4 ms
load=0.0 ms prefill=8445.4 ms
first_token=8551.2 ms generation=13549.6 ms total_runtime=22014.2 ms
json_decode=1.5 ms validation=33.1 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=519 output_tokens=58
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:05:16Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:05:16Z rss_mb=685 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:05:16Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:05:24Z rss_mb=658 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:05:24Z rss_mb=658 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:05:38Z rss_mb=680 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r08: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected rejection; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Отправить ведомость",
 "timeText": "в 13:45",
 "repeatText": "Каждую последнюю пятницу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BCDD3784-04D3-4F57-9E3A-74D89892417F status=failed started=2026-12-03T17:05:38Z finished=2026-12-03T17:05:56Z
json_attempt_id=BCDD3784-04D3-4F57-9E3A-74D89892417F json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18309.4 ms
load=0.0 ms prefill=9125.4 ms
first_token=9597.9 ms generation=8766.8 ms total_runtime=18286.6 ms
json_decode=0.4 ms validation=3.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=514 output_tokens=42
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:05:38Z rss_mb=679 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:05:38Z rss_mb=679 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:05:38Z rss_mb=679 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:05:47Z rss_mb=666 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:05:47Z rss_mb=666 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:05:56Z rss_mb=687 footprint_mb=206 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
