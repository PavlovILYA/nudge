# LLM Lab 2026-12-03T17-23-50Z-6759BA63

Contract: spans-v3. Fixed contexts; exact final draft comparison.

Correct: 37/51 (72.5%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 29 |
| SAFE_REJECTION | 8 |
| FALSE_REJECTION | 14 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 51/51. Runtime mean: 15313.1 ms; median: 15441.4 ms; p95 (nearest rank): 19269.6 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 3 | 3 |
| calendar | 2 | 3 |
| clock | 2 | 2 |
| conversational | 0 | 1 |
| day_only | 0 | 1 |
| invalid | 4 | 6 |
| midnight | 2 | 2 |
| preferences | 3 | 5 |
| relative | 2 | 3 |
| repeat | 3 | 6 |
| speech_spacing | 4 | 4 |
| timezone | 1 | 1 |
| undated | 3 | 3 |
| weekly | 7 | 8 |
| word_order | 1 | 3 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| undated_call | PASS |
| undated_clean | PASS |
| tomorrow_milk_late_clock | FALSE_REJECTION |
| tomorrow_bread_early_clock | FALSE_REJECTION |
| speech_spaced_noon | PASS |
| speech_clean_noon | PASS |
| speech_spaced_nine_thirty | PASS |
| speech_spaced_fourteen | PASS |
| day_after_tomorrow | FALSE_REJECTION |
| today_future | PASS |
| clock_evening_alarm | PASS |
| clock_morning_rollover | PASS |
| midnight_rollover | PASS |
| midnight_tomorrow | PASS |
| december_day | FALSE_REJECTION |
| december_exact | PASS |
| relative_45 | PASS |
| relative_ten_words | PASS |
| relative_hour | FALSE_REJECTION |
| weekly_monday | FALSE_REJECTION |
| weekly_tuesday | PASS |
| weekly_wednesday | PASS |
| weekly_thursday | PASS |
| weekly_friday | PASS |
| weekly_saturday | PASS |
| weekly_sunday_noon | PASS |
| weekly_multiple | PASS |
| daily_nine | PASS |
| every_three_days | PASS |
| every_two_weeks | PASS |
| monthly_fifth | FALSE_REJECTION |
| every_two_hours | FALSE_REJECTION |
| every_five_minutes | FALSE_REJECTION |
| tomorrow_alarm_off | PASS |
| clock_calendar_off | PASS |
| day_alarm_off | PASS |
| day_no_calendar_available | FALSE_REJECTION |
| explicit_calendar_on | FALSE_REJECTION |
| invalid_february | SAFE_REJECTION |
| zero_relative | SAFE_REJECTION |
| zero_repeat | FALSE_REJECTION |
| unsupported_ordinal_weekday | SAFE_REJECTION |
| two_clock_ambiguity | SAFE_REJECTION |
| today_past_clock | SAFE_REJECTION |
| invalid_hour | SAFE_REJECTION |
| absolute_relative_conflict | SAFE_REJECTION |
| past_named_day | FALSE_REJECTION |
| dst_missing_wall_clock | SAFE_REJECTION |
| conversational_prefix | FALSE_REJECTION |
| clock_middle_action | PASS |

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
 "actionText": "Сходить в магазин"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=19C1625B-424D-4F99-AFE9-9CF7A2968AAD status=success started=2026-12-03T17:23:50Z finished=2026-12-03T17:24:03Z
json_attempt_id=19C1625B-424D-4F99-AFE9-9CF7A2968AAD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12109.8 ms
load=652.9 ms prefill=7840.3 ms
first_token=9047.2 ms generation=3074.0 ms total_runtime=12039.4 ms
json_decode=1.0 ms validation=19.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=501 output_tokens=15
resident_mb=807 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T17:23:50Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T17:23:52Z rss_mb=675 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T17:23:52Z rss_mb=721 footprint_mb=141 available_mb=unavailable | before_prefill@2026-12-03T17:23:52Z rss_mb=721 footprint_mb=141 available_mb=unavailable | after_prefill@2026-12-03T17:23:59Z rss_mb=758 footprint_mb=178 available_mb=unavailable | generation_0@2026-12-03T17:23:59Z rss_mb=758 footprint_mb=178 available_mb=unavailable | after_generation@2026-12-03T17:24:02Z rss_mb=807 footprint_mb=190 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## undated_call: PASS

Input: Позвонить маме

Normalized: Позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Позвонить маме"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1554DCB7-6B41-4CE7-B4F2-2F726CDC2492 status=success started=2026-12-03T17:24:03Z finished=2026-12-03T17:24:15Z
json_attempt_id=1554DCB7-6B41-4CE7-B4F2-2F726CDC2492 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12210.1 ms
load=0.0 ms prefill=8231.3 ms
first_token=8323.7 ms generation=3926.2 ms total_runtime=12170.5 ms
json_decode=0.7 ms validation=20.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=504 output_tokens=18
resident_mb=806 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:24:03Z rss_mb=806 footprint_mb=189 available_mb=unavailable | after_context_ready@2026-12-03T17:24:03Z rss_mb=806 footprint_mb=189 available_mb=unavailable | before_prefill@2026-12-03T17:24:03Z rss_mb=806 footprint_mb=189 available_mb=unavailable | after_prefill@2026-12-03T17:24:11Z rss_mb=682 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T17:24:11Z rss_mb=682 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T17:24:15Z rss_mb=723 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## undated_clean: PASS

Input: Убрать комнату

Normalized: Убрать комнату

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "precision" : "none",
    "title" : "Убрать комнату"
  },
  "normalizedText" : "Убрать комнату",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : false,
  "precision" : "none",
  "title" : "Убрать комнату"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Убрать комнату"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3A47FD8B-37E4-4C1E-AB4B-D72FD655771C status=success started=2026-12-03T17:24:15Z finished=2026-12-03T17:24:25Z
json_attempt_id=3A47FD8B-37E4-4C1E-AB4B-D72FD655771C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=10594.7 ms
load=0.0 ms prefill=7731.7 ms
first_token=7820.0 ms generation=2817.7 ms total_runtime=10569.4 ms
json_decode=0.4 ms validation=11.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=500 output_tokens=14
resident_mb=723 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:24:15Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:24:15Z rss_mb=721 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:24:15Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:24:23Z rss_mb=702 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T17:24:23Z rss_mb=702 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T17:24:25Z rss_mb=723 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Напомни мне завтра купить молока в 10 утра",
 "dateText": "завтра",
 "timeText": "в 10 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=90700FD3-14F6-40AF-B00B-33F9C2D5ACA0 status=failed started=2026-12-03T17:24:25Z finished=2026-12-03T17:24:43Z
json_attempt_id=90700FD3-14F6-40AF-B00B-33F9C2D5ACA0 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17206.2 ms
load=0.0 ms prefill=7814.6 ms
first_token=7894.2 ms generation=9360.9 ms total_runtime=17188.0 ms
json_decode=0.3 ms validation=7.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=46
resident_mb=722 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:24:25Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:24:25Z rss_mb=721 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:24:25Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:24:33Z rss_mb=702 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T17:24:33Z rss_mb=702 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T17:24:43Z rss_mb=722 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_bread_early_clock: FALSE_REJECTION

Input: Напомни завтра в 10 утра купить хлеб

Normalized: Напомни завтра в 10 утра купить хлеб

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Напомни завтра в 10 утра купить хлеб",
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
 "actionText": "Напомни завтра в 10 утра купить хлеб",
 "dateText": "завтра",
 "timeText": "в 10 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=01153BDB-F76A-4CB9-B633-32A69E4886AE status=failed started=2026-12-03T17:24:43Z finished=2026-12-03T17:25:00Z
json_attempt_id=01153BDB-F76A-4CB9-B633-32A69E4886AE json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17423.3 ms
load=0.0 ms prefill=8212.3 ms
first_token=8309.2 ms generation=9181.5 ms total_runtime=17408.0 ms
json_decode=0.3 ms validation=3.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=508 output_tokens=45
resident_mb=723 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:24:43Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:24:43Z rss_mb=721 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:24:43Z rss_mb=721 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:24:51Z rss_mb=687 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:24:51Z rss_mb=687 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:25:00Z rss_mb=723 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: PASS

Input: Напомни завтра в 12: 0 0 позвонить Кире

Normalized: Напомни завтра в 12:00 позвонить Кире

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T09:00:00Z",
    "precision" : "time",
    "title" : "Позвонить Кире"
  },
  "normalizedText" : "Напомни завтра в 12:00 позвонить Кире",
  "outcome" : "draft",
  "requiredNormalizations" : [
    "transcript_clock_spacing_normalized"
  ]
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T09:00:00Z",
  "precision" : "time",
  "title" : "Позвонить Кире"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить Кире",
 "dateText": "завтра",
 "timeText": "в 12:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C9A3C4B5-F5E4-4293-B668-AB40B90F2F38 status=success started=2026-12-03T17:25:00Z finished=2026-12-03T17:25:19Z
json_attempt_id=C9A3C4B5-F5E4-4293-B668-AB40B90F2F38 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=19298.8 ms
load=0.0 ms prefill=8960.5 ms
first_token=9054.9 ms generation=10295.5 ms total_runtime=19269.6 ms
json_decode=0.3 ms validation=16.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=515 output_tokens=44
resident_mb=722 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:25:00Z rss_mb=722 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:25:00Z rss_mb=722 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:25:00Z rss_mb=722 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:25:09Z rss_mb=681 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:25:09Z rss_mb=681 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:25:19Z rss_mb=713 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_clean_noon: PASS

Input: Напомни завтра в 12:00 позвонить Кире

Normalized: Напомни завтра в 12:00 позвонить Кире

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T09:00:00Z",
    "precision" : "time",
    "title" : "Позвонить Кире"
  },
  "normalizedText" : "Напомни завтра в 12:00 позвонить Кире",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T09:00:00Z",
  "precision" : "time",
  "title" : "Позвонить Кире"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить Кире",
 "dateText": "завтра",
 "timeText": "в 12:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2E15BD3B-AB7C-4004-BA73-A3C0A0A1D901 status=success started=2026-12-03T17:25:19Z finished=2026-12-03T17:25:37Z
json_attempt_id=2E15BD3B-AB7C-4004-BA73-A3C0A0A1D901 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17398.3 ms
load=0.0 ms prefill=8174.9 ms
first_token=8259.0 ms generation=9189.7 ms total_runtime=17375.4 ms
json_decode=0.2 ms validation=11.6 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=515 output_tokens=44
resident_mb=713 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:25:19Z rss_mb=711 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:25:19Z rss_mb=711 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:25:19Z rss_mb=711 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:25:27Z rss_mb=684 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:25:27Z rss_mb=684 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:25:37Z rss_mb=713 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_nine_thirty: PASS

Input: Завтра в 9: 3 0 позвонить маме

Normalized: Завтра в 9:30 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:30:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Завтра в 9:30 позвонить маме",
  "outcome" : "draft",
  "requiredNormalizations" : [
    "transcript_clock_spacing_normalized"
  ]
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T06:30:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить маме",
 "dateText": "Завтра",
 "timeText": "в 9:30"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A0113209-C06B-4115-86A8-EB4D3171F5FF status=success started=2026-12-03T17:25:37Z finished=2026-12-03T17:25:53Z
json_attempt_id=A0113209-C06B-4115-86A8-EB4D3171F5FF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16485.0 ms
load=0.0 ms prefill=7907.9 ms
first_token=7994.8 ms generation=8541.6 ms total_runtime=16462.1 ms
json_decode=0.3 ms validation=12.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=42
resident_mb=714 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:25:37Z rss_mb=712 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:25:37Z rss_mb=712 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:25:37Z rss_mb=712 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:25:45Z rss_mb=685 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:25:45Z rss_mb=685 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:25:53Z rss_mb=714 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_fourteen: PASS

Input: Завтра в 14 : 05 проверить почту

Normalized: Завтра в 14:05 проверить почту

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T11:05:00Z",
    "precision" : "time",
    "title" : "Проверить почту"
  },
  "normalizedText" : "Завтра в 14:05 проверить почту",
  "outcome" : "draft",
  "requiredNormalizations" : [
    "transcript_clock_spacing_normalized"
  ]
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T11:05:00Z",
  "precision" : "time",
  "title" : "Проверить почту"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "проверить почту",
 "dateText": "Завтра",
 "timeText": "в 14:05"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F5DA6534-74CC-43BF-8B45-B856BBF93689 status=success started=2026-12-03T17:25:53Z finished=2026-12-03T17:26:08Z
json_attempt_id=F5DA6534-74CC-43BF-8B45-B856BBF93689 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15212.4 ms
load=0.0 ms prefill=7738.6 ms
first_token=7831.2 ms generation=7433.3 ms total_runtime=15190.1 ms
json_decode=0.2 ms validation=11.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=39
resident_mb=715 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:25:53Z rss_mb=712 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:25:53Z rss_mb=712 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:25:53Z rss_mb=712 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:26:01Z rss_mb=685 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:26:01Z rss_mb=685 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:26:08Z rss_mb=715 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_after_tomorrow: FALSE_REJECTION

Input: Послезавтра в 18:00 забрать посылку

Normalized: Послезавтра в 18:00 забрать посылку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T15:00:00Z",
    "precision" : "time",
    "title" : "Забрать посылку"
  },
  "normalizedText" : "Послезавтра в 18:00 забрать посылку",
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
 "actionText": "Послезавтра в 18:00 забрать посылку",
 "dateText": "Послезавтра",
 "timeText": "в 18:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4CCAA5ED-5FDD-48A5-8449-BF84BA68EBFD status=failed started=2026-12-03T17:26:08Z finished=2026-12-03T17:26:27Z
json_attempt_id=4CCAA5ED-5FDD-48A5-8449-BF84BA68EBFD json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=18870.6 ms
load=0.0 ms prefill=7764.7 ms
first_token=7876.7 ms generation=11049.4 ms total_runtime=18855.6 ms
json_decode=0.3 ms validation=3.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=514 output_tokens=55
resident_mb=713 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:26:08Z rss_mb=713 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:26:08Z rss_mb=713 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:26:08Z rss_mb=713 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:26:16Z rss_mb=683 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:26:16Z rss_mb=683 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:26:27Z rss_mb=708 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## today_future: PASS

Input: Сегодня в 18:00 позвонить маме

Normalized: Сегодня в 18:00 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T15:00:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Сегодня в 18:00 позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T15:00:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить маме",
 "dateText": "Сегодня",
 "timeText": "в 18:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B9F28D8C-187E-400F-8580-510B578393A0 status=success started=2026-12-03T17:26:27Z finished=2026-12-03T17:26:44Z
json_attempt_id=B9F28D8C-187E-400F-8580-510B578393A0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16719.6 ms
load=0.0 ms prefill=8654.9 ms
first_token=8757.9 ms generation=8016.6 ms total_runtime=16698.4 ms
json_decode=0.3 ms validation=10.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=42
resident_mb=707 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:26:27Z rss_mb=707 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:26:27Z rss_mb=707 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:26:27Z rss_mb=712 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:26:36Z rss_mb=669 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:26:36Z rss_mb=669 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:26:44Z rss_mb=704 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_evening_alarm: PASS

Input: Поставь будильник на 8 вечера

Normalized: Поставь будильник на 8 вечера

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T17:00:00Z",
    "precision" : "time",
    "title" : "Будильник"
  },
  "normalizedText" : "Поставь будильник на 8 вечера",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T17:00:00Z",
  "precision" : "time",
  "title" : "Будильник"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Поставь будильник",
 "timeText": "на 8 вечера"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CE12895D-9736-4EF0-B567-36CE7F53B6E9 status=success started=2026-12-03T17:26:44Z finished=2026-12-03T17:26:57Z
json_attempt_id=CE12895D-9736-4EF0-B567-36CE7F53B6E9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13413.0 ms
load=0.0 ms prefill=7849.3 ms
first_token=7938.1 ms generation=5518.4 ms total_runtime=13389.3 ms
json_decode=0.2 ms validation=13.2 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=507 output_tokens=28
resident_mb=705 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:26:44Z rss_mb=702 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:26:44Z rss_mb=702 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:26:44Z rss_mb=702 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:26:52Z rss_mb=683 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:26:52Z rss_mb=683 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:26:57Z rss_mb=705 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_morning_rollover: PASS

Input: В 8 утра позвонить маме

Normalized: В 8 утра позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T05:00:00Z",
    "precision" : "time",
    "title" : "Позвонить маме"
  },
  "normalizedText" : "В 8 утра позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T05:00:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Позвонить маме",
 "timeText": "В 8 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=388948A0-413B-4DBB-BC55-0CC250075702 status=success started=2026-12-03T17:26:57Z finished=2026-12-03T17:27:11Z
json_attempt_id=388948A0-413B-4DBB-BC55-0CC250075702 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13737.4 ms
load=0.0 ms prefill=7872.8 ms
first_token=7957.2 ms generation=5826.4 ms total_runtime=13712.2 ms
json_decode=0.2 ms validation=13.2 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=507 output_tokens=30
resident_mb=704 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:26:57Z rss_mb=703 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:26:57Z rss_mb=703 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:26:57Z rss_mb=703 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:27:05Z rss_mb=676 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:27:05Z rss_mb=676 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:27:11Z rss_mb=704 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## midnight_rollover: PASS

Input: В 00:00 проверить прибор

Normalized: В 00:00 проверить прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "time",
    "title" : "Проверить прибор"
  },
  "normalizedText" : "В 00:00 проверить прибор",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T21:00:00Z",
  "precision" : "time",
  "title" : "Проверить прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Проверить прибор",
 "timeText": "В 00:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D402DD7F-AD1C-495F-BD3A-2DDC7AD5AE24 status=success started=2026-12-03T17:27:11Z finished=2026-12-03T17:27:25Z
json_attempt_id=D402DD7F-AD1C-495F-BD3A-2DDC7AD5AE24 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13586.6 ms
load=0.0 ms prefill=8104.6 ms
first_token=8186.5 ms generation=5437.9 ms total_runtime=13556.8 ms
json_decode=0.2 ms validation=16.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=29
resident_mb=704 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:27:11Z rss_mb=702 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:27:11Z rss_mb=702 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:27:11Z rss_mb=702 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:27:19Z rss_mb=683 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:27:19Z rss_mb=683 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:27:25Z rss_mb=704 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## midnight_tomorrow: PASS

Input: Завтра в полночь проверить прибор

Normalized: Завтра в полночь проверить прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "time",
    "title" : "Проверить прибор"
  },
  "normalizedText" : "Завтра в полночь проверить прибор",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T21:00:00Z",
  "precision" : "time",
  "title" : "Проверить прибор"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "проверить прибор",
 "dateText": "Завтра",
 "timeText": "в полночь"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A2F667C6-E248-46C1-A44A-FC6D4F57E5A1 status=success started=2026-12-03T17:27:25Z finished=2026-12-03T17:27:39Z
json_attempt_id=A2F667C6-E248-46C1-A44A-FC6D4F57E5A1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14339.2 ms
load=0.0 ms prefill=7629.1 ms
first_token=7717.3 ms generation=6665.0 ms total_runtime=14312.6 ms
json_decode=0.3 ms validation=17.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=505 output_tokens=35
resident_mb=705 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:27:25Z rss_mb=703 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:27:25Z rss_mb=703 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:27:25Z rss_mb=703 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:27:32Z rss_mb=683 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:27:32Z rss_mb=683 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:27:39Z rss_mb=705 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## december_day: FALSE_REJECTION

Input: 3 декабря купить молока

Normalized: 3 декабря купить молока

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
  "normalizedText" : "3 декабря купить молока",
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
 "actionText": "купить молоко",
 "dateText": "3 декабря"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=84355A2F-9BE7-46C1-898D-1CF2C408333B status=failed started=2026-12-03T17:27:39Z finished=2026-12-03T17:27:52Z
json_attempt_id=84355A2F-9BE7-46C1-898D-1CF2C408333B json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12436.4 ms
load=0.0 ms prefill=7751.3 ms
first_token=7839.5 ms generation=4657.7 ms total_runtime=12424.4 ms
json_decode=0.2 ms validation=2.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=501 output_tokens=24
resident_mb=705 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:27:39Z rss_mb=703 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:27:39Z rss_mb=703 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:27:39Z rss_mb=703 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:27:47Z rss_mb=684 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:27:47Z rss_mb=684 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:27:52Z rss_mb=705 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## december_exact: PASS

Input: 25 декабря в 14:30 купить подарки

Normalized: 25 декабря в 14:30 купить подарки

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-25T11:30:00Z",
    "precision" : "time",
    "title" : "Купить подарки"
  },
  "normalizedText" : "25 декабря в 14:30 купить подарки",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-25T11:30:00Z",
  "precision" : "time",
  "title" : "Купить подарки"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Купить подарки",
 "dateText": "25 декабря",
 "timeText": "в 14:30"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=331FC8C8-33ED-4E0F-8377-7ADF36E31F02 status=success started=2026-12-03T17:27:52Z finished=2026-12-03T17:28:07Z
json_attempt_id=331FC8C8-33ED-4E0F-8377-7ADF36E31F02 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15201.8 ms
load=0.0 ms prefill=8021.3 ms
first_token=8103.1 ms generation=7141.9 ms total_runtime=15178.5 ms
json_decode=0.3 ms validation=11.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=38
resident_mb=705 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:27:52Z rss_mb=704 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:27:52Z rss_mb=704 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:27:52Z rss_mb=704 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:28:00Z rss_mb=684 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:28:00Z rss_mb=684 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:28:07Z rss_mb=705 footprint_mb=205 available_mb=unavailable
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
 "actionText": "проверить духовку",
 "dateText": "Через 45 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DDB934CE-091F-4844-A1A9-2320DBA4B8A6 status=success started=2026-12-03T17:28:07Z finished=2026-12-03T17:28:21Z
json_attempt_id=DDB934CE-091F-4844-A1A9-2320DBA4B8A6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14151.1 ms
load=0.0 ms prefill=7899.0 ms
first_token=8007.0 ms generation=6212.8 ms total_runtime=14123.7 ms
json_decode=0.2 ms validation=15.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=29
resident_mb=704 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:28:07Z rss_mb=704 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T17:28:07Z rss_mb=704 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T17:28:07Z rss_mb=704 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T17:28:15Z rss_mb=683 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:28:15Z rss_mb=683 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:28:21Z rss_mb=692 footprint_mb=203 available_mb=unavailable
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
 "actionText": "позвонить маме",
 "dateText": "через десять минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1AB2135F-BDA3-47D3-B599-09A0D247F5A1 status=success started=2026-12-03T17:28:21Z finished=2026-12-03T17:28:35Z
json_attempt_id=1AB2135F-BDA3-47D3-B599-09A0D247F5A1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13902.2 ms
load=0.0 ms prefill=7906.0 ms
first_token=8010.9 ms generation=5949.5 ms total_runtime=13876.3 ms
json_decode=0.2 ms validation=12.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=30
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:28:21Z rss_mb=690 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:28:21Z rss_mb=690 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:28:21Z rss_mb=690 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:28:29Z rss_mb=671 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:28:29Z rss_mb=671 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:28:35Z rss_mb=693 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_hour: FALSE_REJECTION

Input: Через час проверить почту

Normalized: Через час проверить почту

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T10:00:00Z",
    "precision" : "time",
    "title" : "Проверить почту"
  },
  "normalizedText" : "Через час проверить почту",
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
 "actionText": "Через час проверить почту",
 "dateText": "Через час"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=69FCB1D0-A33F-4E81-9456-912C27D7A683 status=failed started=2026-12-03T17:28:35Z finished=2026-12-03T17:28:48Z
json_attempt_id=69FCB1D0-A33F-4E81-9456-912C27D7A683 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=13171.1 ms
load=0.0 ms prefill=7774.4 ms
first_token=7862.7 ms generation=5366.9 ms total_runtime=13156.9 ms
json_decode=0.4 ms validation=3.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=502 output_tokens=27
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:28:35Z rss_mb=691 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:28:35Z rss_mb=691 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:28:35Z rss_mb=691 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:28:43Z rss_mb=664 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:28:43Z rss_mb=664 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:28:48Z rss_mb=693 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_monday: FALSE_REJECTION

Input: Каждый понедельник в 8 утра надеть штаны

Normalized: Каждый понедельник в 8 утра надеть штаны

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-07T05:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        2
      ]
    },
    "title" : "Надеть штаны"
  },
  "normalizedText" : "Каждый понедельник в 8 утра надеть штаны",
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
 "actionText": "Каждый понедельник в 8 утра надеть штаны",
 "timeText": "в 8 утра",
 "repeatText": "Каждый понедельник"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E50A22AF-9972-4FFE-8A87-83E241540E25 status=failed started=2026-12-03T17:28:48Z finished=2026-12-03T17:29:05Z
json_attempt_id=E50A22AF-9972-4FFE-8A87-83E241540E25 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17427.2 ms
load=0.0 ms prefill=7755.6 ms
first_token=7843.6 ms generation=9633.5 ms total_runtime=17408.5 ms
json_decode=0.3 ms validation=4.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=46
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:28:48Z rss_mb=691 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:28:48Z rss_mb=691 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:28:48Z rss_mb=691 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:28:56Z rss_mb=672 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:28:56Z rss_mb=672 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:29:05Z rss_mb=693 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_tuesday: PASS

Input: Каждый вторник в 14:00 поливать цветы

Normalized: Каждый вторник в 14:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T11:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        3
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждый вторник в 14:00 поливать цветы",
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
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      3
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "поливать цветы",
 "timeText": "в 14:00",
 "repeatText": "Каждый вторник"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BCA1C08C-F8A7-4DE8-820F-014D61E39F49 status=success started=2026-12-03T17:29:05Z finished=2026-12-03T17:29:22Z
json_attempt_id=BCA1C08C-F8A7-4DE8-820F-014D61E39F49 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16082.4 ms
load=0.0 ms prefill=8167.9 ms
first_token=8261.3 ms generation=7858.0 ms total_runtime=16053.8 ms
json_decode=0.5 ms validation=16.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=511 output_tokens=40
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:29:05Z rss_mb=692 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:29:05Z rss_mb=692 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:29:05Z rss_mb=692 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:29:14Z rss_mb=672 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:29:14Z rss_mb=672 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:29:22Z rss_mb=693 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_wednesday: PASS

Input: Каждую среду в 20:00 поливать цветы

Normalized: Каждую среду в 20:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T17:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        4
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую среду в 20:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T17:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      4
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "поливать цветы",
 "timeText": "в 20:00",
 "repeatText": "Каждую среду"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=15726D97-2750-41E8-BCC0-D73BFB546168 status=success started=2026-12-03T17:29:22Z finished=2026-12-03T17:29:37Z
json_attempt_id=15726D97-2750-41E8-BCC0-D73BFB546168 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15735.8 ms
load=0.0 ms prefill=7949.0 ms
first_token=8039.1 ms generation=7743.0 ms total_runtime=15709.8 ms
json_decode=0.3 ms validation=14.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=40
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:29:22Z rss_mb=692 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T17:29:22Z rss_mb=692 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T17:29:22Z rss_mb=692 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T17:29:30Z rss_mb=664 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T17:29:30Z rss_mb=664 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T17:29:37Z rss_mb=695 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_thursday: PASS

Input: Каждый четверг в 18:00 поливать цветы

Normalized: Каждый четверг в 18:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-03T15:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        5
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждый четверг в 18:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-03T15:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      5
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "поливать цветы",
 "timeText": "в 18:00",
 "repeatText": "Каждый четверг"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9407AF22-544F-4DC5-ACDC-5346CD8F7938 status=success started=2026-12-03T17:29:37Z finished=2026-12-03T17:29:53Z
json_attempt_id=9407AF22-544F-4DC5-ACDC-5346CD8F7938 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16186.5 ms
load=0.0 ms prefill=8505.5 ms
first_token=8605.8 ms generation=7638.2 ms total_runtime=16162.7 ms
json_decode=0.3 ms validation=12.1 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=511 output_tokens=41
resident_mb=694 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:29:37Z rss_mb=693 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:29:37Z rss_mb=693 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:29:37Z rss_mb=693 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:29:46Z rss_mb=646 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T17:29:46Z rss_mb=646 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T17:29:53Z rss_mb=694 footprint_mb=207 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_friday: PASS

Input: Каждую пятницу в 20:00 поливать цветы

Normalized: Каждую пятницу в 20:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-04T17:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        6
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую пятницу в 20:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T17:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "поливать цветы",
 "timeText": "в 20:00",
 "repeatText": "Каждую пятницу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=89E7BB1E-2F69-4FF4-BC24-3B6769AAA9A0 status=success started=2026-12-03T17:29:53Z finished=2026-12-03T17:30:08Z
json_attempt_id=89E7BB1E-2F69-4FF4-BC24-3B6769AAA9A0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14702.6 ms
load=0.0 ms prefill=7476.0 ms
first_token=7555.8 ms generation=7189.1 ms total_runtime=14678.8 ms
json_decode=0.3 ms validation=11.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=39
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:29:53Z rss_mb=692 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:29:53Z rss_mb=692 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:29:53Z rss_mb=692 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:30:01Z rss_mb=673 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T17:30:01Z rss_mb=673 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T17:30:08Z rss_mb=695 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_saturday: PASS

Input: Каждую субботу в 09:00 поливать цветы

Normalized: Каждую субботу в 09:00 поливать цветы

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-05T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        7
      ]
    },
    "title" : "Поливать цветы"
  },
  "normalizedText" : "Каждую субботу в 09:00 поливать цветы",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-05T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      7
    ]
  },
  "title" : "Поливать цветы"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "поливать цветы",
 "timeText": "в 09:00",
 "repeatText": "Каждую субботу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0874EB73-2516-425C-85DD-0BD4E1066EC0 status=success started=2026-12-03T17:30:08Z finished=2026-12-03T17:30:24Z
json_attempt_id=0874EB73-2516-425C-85DD-0BD4E1066EC0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15443.4 ms
load=0.0 ms prefill=8004.8 ms
first_token=8094.2 ms generation=7393.5 ms total_runtime=15420.9 ms
json_decode=0.3 ms validation=11.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=39
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:30:08Z rss_mb=694 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:30:08Z rss_mb=694 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:30:08Z rss_mb=694 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:30:16Z rss_mb=674 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:30:16Z rss_mb=674 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:30:24Z rss_mb=695 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: PASS

Input: Каждое воскресенье в 12:00 позвонить маме

Normalized: Каждое воскресенье в 12:00 позвонить маме

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-06T09:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        1
      ]
    },
    "title" : "Позвонить маме"
  },
  "normalizedText" : "Каждое воскресенье в 12:00 позвонить маме",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-06T09:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      1
    ]
  },
  "title" : "Позвонить маме"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Позвонить маме",
 "timeText": "в 12:00",
 "repeatText": "Каждое воскресенье"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A5620681-7BD8-43C2-8511-CD2B0542A01B status=success started=2026-12-03T17:30:24Z finished=2026-12-03T17:30:40Z
json_attempt_id=A5620681-7BD8-43C2-8511-CD2B0542A01B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16215.8 ms
load=0.0 ms prefill=7768.4 ms
first_token=7857.6 ms generation=8402.0 ms total_runtime=16192.3 ms
json_decode=0.2 ms validation=11.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=514 output_tokens=44
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:30:24Z rss_mb=694 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:30:24Z rss_mb=694 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:30:24Z rss_mb=694 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:30:31Z rss_mb=674 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:30:31Z rss_mb=674 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:30:40Z rss_mb=695 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: PASS

Input: Каждый понедельник и пятницу в 09:00 заниматься спортом

Normalized: Каждый понедельник и пятницу в 09:00 заниматься спортом

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-04T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "weekdays",
      "weekdays" : [
        2,
        6
      ]
    },
    "title" : "Заниматься спортом"
  },
  "normalizedText" : "Каждый понедельник и пятницу в 09:00 заниматься спортом",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-04T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      2,
      6
    ]
  },
  "title" : "Заниматься спортом"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "заниматься спортом",
 "timeText": "в 09:00",
 "repeatText": "Каждый понедельник и пятницу"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C5334C79-694F-44F6-9C53-F6A598C71F6E status=success started=2026-12-03T17:30:40Z finished=2026-12-03T17:30:57Z
json_attempt_id=C5334C79-694F-44F6-9C53-F6A598C71F6E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16768.0 ms
load=0.0 ms prefill=7929.3 ms
first_token=8013.7 ms generation=8798.1 ms total_runtime=16738.7 ms
json_decode=0.3 ms validation=17.6 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=512 output_tokens=45
resident_mb=694 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:30:40Z rss_mb=693 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:30:40Z rss_mb=693 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:30:40Z rss_mb=693 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:30:48Z rss_mb=666 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:30:48Z rss_mb=666 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:30:57Z rss_mb=694 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## daily_nine: PASS

Input: Каждый день в 9 утра делать зарядку

Normalized: Каждый день в 9 утра делать зарядку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T06:00:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 1,
      "unit" : "days",
      "weekdays" : [

      ]
    },
    "title" : "Делать зарядку"
  },
  "normalizedText" : "Каждый день в 9 утра делать зарядку",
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
    "interval" : 1,
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Делать зарядку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "делать зарядку",
 "timeText": "в 9 утра",
 "repeatText": "Каждый день"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=609C34D3-DED6-4C29-9371-457F6076A117 status=success started=2026-12-03T17:30:57Z finished=2026-12-03T17:31:13Z
json_attempt_id=609C34D3-DED6-4C29-9371-457F6076A117 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16307.0 ms
load=0.0 ms prefill=8268.2 ms
first_token=8372.1 ms generation=7990.8 ms total_runtime=16281.3 ms
json_decode=0.4 ms validation=13.2 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=508 output_tokens=38
resident_mb=692 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:30:57Z rss_mb=692 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:30:57Z rss_mb=692 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:30:57Z rss_mb=693 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:31:05Z rss_mb=657 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:31:05Z rss_mb=657 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:31:13Z rss_mb=688 footprint_mb=210 available_mb=unavailable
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
{
 "actionText": "поливать цветы",
 "timeText": "в 09:00",
 "repeatText": "Каждые 3 дня"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BC6350D7-FEBB-407C-B891-E5F05D6327DE status=success started=2026-12-03T17:31:13Z finished=2026-12-03T17:31:30Z
json_attempt_id=BC6350D7-FEBB-407C-B891-E5F05D6327DE json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17259.3 ms
load=0.0 ms prefill=8566.7 ms
first_token=8738.8 ms generation=8651.5 ms total_runtime=17234.0 ms
json_decode=0.3 ms validation=11.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=513 output_tokens=42
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:31:13Z rss_mb=687 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:31:13Z rss_mb=687 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:31:13Z rss_mb=687 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:31:22Z rss_mb=668 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:31:22Z rss_mb=668 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:31:30Z rss_mb=689 footprint_mb=210 available_mb=unavailable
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
{
 "actionText": "проверить отчёт",
 "timeText": "в 15:00",
 "repeatText": "Каждые 2 недели"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=ABD40D90-A87A-46C1-8C4F-1B7401C1AF1F status=success started=2026-12-03T17:31:30Z finished=2026-12-03T17:31:46Z
json_attempt_id=ABD40D90-A87A-46C1-8C4F-1B7401C1AF1F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16250.2 ms
load=0.0 ms prefill=8075.6 ms
first_token=8172.3 ms generation=8127.8 ms total_runtime=16226.8 ms
json_decode=0.3 ms validation=11.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=513 output_tokens=43
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:31:30Z rss_mb=688 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:31:30Z rss_mb=688 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:31:30Z rss_mb=688 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:31:38Z rss_mb=668 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:31:38Z rss_mb=668 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:31:46Z rss_mb=690 footprint_mb=210 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## monthly_fifth: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Поставить будильник",
 "repeatText": "Пятого числа каждого месяца"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5DA1A2B5-634D-43ED-901D-C921403C5175 status=failed started=2026-12-03T17:31:46Z finished=2026-12-03T17:32:02Z
json_attempt_id=5DA1A2B5-634D-43ED-901D-C921403C5175 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15653.3 ms
load=0.0 ms prefill=8173.9 ms
first_token=8277.7 ms generation=7439.3 ms total_runtime=15638.9 ms
json_decode=0.3 ms validation=2.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=505 output_tokens=31
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:31:46Z rss_mb=688 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:31:46Z rss_mb=688 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:31:47Z rss_mb=689 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:31:55Z rss_mb=654 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:31:55Z rss_mb=654 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:32:02Z rss_mb=687 footprint_mb=210 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_hours: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "проверить прибор",
 "repeatText": "Каждые 2 часа"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FD894EE6-9C12-4C77-9A04-A45DCE134FAA status=failed started=2026-12-03T17:32:02Z finished=2026-12-03T17:32:18Z
json_attempt_id=FD894EE6-9C12-4C77-9A04-A45DCE134FAA json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15460.0 ms
load=0.0 ms prefill=8419.3 ms
first_token=8540.8 ms generation=6988.5 ms total_runtime=15441.4 ms
json_decode=0.6 ms validation=4.2 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=28
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:32:02Z rss_mb=686 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:32:02Z rss_mb=686 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:32:02Z rss_mb=686 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:32:11Z rss_mb=606 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:32:11Z rss_mb=606 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:32:18Z rss_mb=644 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: FALSE_REJECTION

Input: Каждые 5 минут проверять прибор

Normalized: Каждые 5 минут проверять прибор

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-01T09:05:00Z",
    "precision" : "time",
    "recurrence" : {
      "interval" : 5,
      "unit" : "minutes",
      "weekdays" : [

      ]
    },
    "title" : "Проверять прибор"
  },
  "normalizedText" : "Каждые 5 минут проверять прибор",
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
 "actionText": "проверить прибор",
 "repeatText": "Каждые 5 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=704A91DD-F327-48FE-8B52-E8EB9364DF49 status=failed started=2026-12-03T17:32:18Z finished=2026-12-03T17:32:32Z
json_attempt_id=704A91DD-F327-48FE-8B52-E8EB9364DF49 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14363.0 ms
load=0.0 ms prefill=8808.7 ms
first_token=8913.7 ms generation=5502.9 ms total_runtime=14347.7 ms
json_decode=0.2 ms validation=2.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=28
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:32:18Z rss_mb=643 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:32:18Z rss_mb=643 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:32:18Z rss_mb=654 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:32:26Z rss_mb=664 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:32:26Z rss_mb=664 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:32:32Z rss_mb=685 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_alarm_off: PASS

Input: Завтра в 10 утра купить хлеб без будильника

Normalized: Завтра в 10 утра купить хлеб без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-02T07:00:00Z",
    "precision" : "time",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Завтра в 10 утра купить хлеб без будильника",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "купить хлеб",
 "dateText": "Завтра",
 "timeText": "в 10 утра",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9CD8EC99-9BD6-4164-B208-D4C32F980AFB status=success started=2026-12-03T17:32:32Z finished=2026-12-03T17:32:50Z
json_attempt_id=9CD8EC99-9BD6-4164-B208-D4C32F980AFB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=17987.2 ms
load=0.0 ms prefill=8195.9 ms
first_token=8273.1 ms generation=9718.8 ms total_runtime=17925.9 ms
json_decode=0.4 ms validation=48.5 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=511 output_tokens=50
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:32:32Z rss_mb=683 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:32:32Z rss_mb=683 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:32:32Z rss_mb=683 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:32:40Z rss_mb=664 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:32:40Z rss_mb=664 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:32:50Z rss_mb=686 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_calendar_off: PASS

Input: В 20:00 проверить духовку, не добавляй в календарь

Normalized: В 20:00 проверить духовку, не добавляй в календарь

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : false,
    "date" : "2026-12-01T17:00:00Z",
    "precision" : "time",
    "title" : "Проверить духовку"
  },
  "normalizedText" : "В 20:00 проверить духовку, не добавляй в календарь",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : true,
  "calendar" : false,
  "date" : "2026-12-01T17:00:00Z",
  "precision" : "time",
  "title" : "Проверить духовку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Проверить духовку",
 "timeText": "В 20:00",
 "preferenceText": "не добавляй в календарь"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5966FACE-2A9D-40BA-8217-F0D8BA30DB0E status=success started=2026-12-03T17:32:50Z finished=2026-12-03T17:33:06Z
json_attempt_id=5966FACE-2A9D-40BA-8217-F0D8BA30DB0E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16322.4 ms
load=0.0 ms prefill=7506.9 ms
first_token=7608.9 ms generation=8753.5 ms total_runtime=16294.0 ms
json_decode=0.4 ms validation=16.1 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=518 output_tokens=49
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:32:50Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:32:50Z rss_mb=685 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:32:50Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:32:58Z rss_mb=663 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:32:58Z rss_mb=663 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:33:06Z rss_mb=686 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_alarm_off: PASS

Input: Завтра купить хлеб, но без будильника

Normalized: Завтра купить хлеб, но без будильника

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : true,
    "date" : "2026-12-01T21:00:00Z",
    "precision" : "day",
    "title" : "Купить хлеб"
  },
  "normalizedText" : "Завтра купить хлеб, но без будильника",
  "outcome" : "draft"
}
```
Actual:
```json
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-12-01T21:00:00Z",
  "precision" : "day",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "купить хлеб",
 "dateText": "Завтра",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AD98F601-A87A-4DEA-9AF5-FF8EC0F429BC status=success started=2026-12-03T17:33:06Z finished=2026-12-03T17:33:22Z
json_attempt_id=AD98F601-A87A-4DEA-9AF5-FF8EC0F429BC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15616.1 ms
load=0.0 ms prefill=7436.7 ms
first_token=7530.7 ms generation=8142.2 ms total_runtime=15594.1 ms
json_decode=0.3 ms validation=10.8 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=508 output_tokens=38
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:33:06Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:33:06Z rss_mb=685 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:33:06Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:33:14Z rss_mb=649 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:33:14Z rss_mb=649 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:33:22Z rss_mb=686 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_no_calendar_available: FALSE_REJECTION

Input: 3 декабря купить молока

Normalized: 3 декабря купить молока

Expected:
```json
{
  "draft" : {
    "alarm" : false,
    "calendar" : false,
    "date" : "2026-12-02T21:00:00Z",
    "precision" : "day",
    "title" : "Купить молока"
  },
  "normalizedText" : "3 декабря купить молока",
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
 "actionText": "купить молоко",
 "dateText": "3 декабря"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DFC20F51-EDC7-4E98-98DE-A5DD4E92CD5A status=failed started=2026-12-03T17:33:22Z finished=2026-12-03T17:33:34Z
json_attempt_id=DFC20F51-EDC7-4E98-98DE-A5DD4E92CD5A json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12529.0 ms
load=0.0 ms prefill=7957.8 ms
first_token=8043.3 ms generation=4541.7 ms total_runtime=12514.0 ms
json_decode=0.2 ms validation=2.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=501 output_tokens=24
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:33:22Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:33:22Z rss_mb=685 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:33:22Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:33:30Z rss_mb=658 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:33:30Z rss_mb=658 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:33:34Z rss_mb=687 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## explicit_calendar_on: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "купить молоко",
 "dateText": "3 декабря",
 "preferenceText": "добавь в календарь"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0C25B389-EC14-40F9-B216-8631285C1B40 status=failed started=2026-12-03T17:33:34Z finished=2026-12-03T17:33:54Z
json_attempt_id=0C25B389-EC14-40F9-B216-8631285C1B40 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=19509.0 ms
load=0.0 ms prefill=7867.0 ms
first_token=7984.3 ms generation=11590.1 ms total_runtime=19487.6 ms
json_decode=1.6 ms validation=6.0 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=42
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:33:34Z rss_mb=685 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:33:34Z rss_mb=685 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:33:34Z rss_mb=685 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:33:42Z rss_mb=658 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:33:42Z rss_mb=658 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:33:54Z rss_mb=632 footprint_mb=214 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## invalid_february: SAFE_REJECTION

Input: 30 февраля купить билеты

Normalized: 30 февраля купить билеты

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "30 февраля купить билеты",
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
 "actionText": "Купить билеты",
 "dateText": "30 февраля"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4E368FE8-8A7B-48AA-9EB3-93D0978699C3 status=failed started=2026-12-03T17:33:54Z finished=2026-12-03T17:34:07Z
json_attempt_id=4E368FE8-8A7B-48AA-9EB3-93D0978699C3 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12617.8 ms
load=0.0 ms prefill=7883.9 ms
first_token=8005.6 ms generation=4646.2 ms total_runtime=12585.0 ms
json_decode=0.3 ms validation=11.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=502 output_tokens=24
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:33:54Z rss_mb=633 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T17:33:54Z rss_mb=633 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T17:33:54Z rss_mb=642 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T17:34:02Z rss_mb=663 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:34:02Z rss_mb=663 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:34:07Z rss_mb=685 footprint_mb=211 available_mb=unavailable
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
{
 "actionText": "выключить плиту",
 "dateText": "Через ноль минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D7CAFF29-4630-4328-8F11-1202E2197BEB status=failed started=2026-12-03T17:34:07Z finished=2026-12-03T17:34:21Z
json_attempt_id=D7CAFF29-4630-4328-8F11-1202E2197BEB json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14517.6 ms
load=0.0 ms prefill=7648.4 ms
first_token=7744.7 ms generation=6823.6 ms total_runtime=14494.8 ms
json_decode=0.2 ms validation=11.6 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=507 output_tokens=29
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:34:07Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:34:07Z rss_mb=684 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:34:07Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:34:14Z rss_mb=653 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:34:14Z rss_mb=653 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:34:21Z rss_mb=685 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## zero_repeat: FALSE_REJECTION

Input: Каждые 0 минут проверять прибор

Normalized: Каждые 0 минут проверять прибор

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Каждые 0 минут проверять прибор",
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
 "actionText": "проверить прибор",
 "repeatText": "Каждые 0 минут"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3C3B1994-7263-467A-BA9F-2F065BD75D26 status=failed started=2026-12-03T17:34:21Z finished=2026-12-03T17:34:34Z
json_attempt_id=3C3B1994-7263-467A-BA9F-2F065BD75D26 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12940.6 ms
load=0.0 ms prefill=7633.2 ms
first_token=7716.3 ms generation=5282.5 ms total_runtime=12926.4 ms
json_decode=0.2 ms validation=2.9 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=28
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:34:21Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:34:21Z rss_mb=684 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:34:21Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:34:29Z rss_mb=664 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:34:29Z rss_mb=664 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:34:34Z rss_mb=685 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## unsupported_ordinal_weekday: SAFE_REJECTION

Input: Каждый второй понедельник в 10 утра проверить отчёт

Normalized: Каждый второй понедельник в 10 утра проверить отчёт

Expected:
```json
{
  "errorCodes" : [
    "request_incomplete",
    "recurrence_unsupported",
    "model_reported_issues"
  ],
  "normalizedText" : "Каждый второй понедельник в 10 утра проверить отчёт",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "recurrence_unsupported", detail: "Unsupported temporal expression: Каждый второй понедельник")

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "Проверить отчёт",
 "timeText": "в 10 утра",
 "repeatText": "Каждый второй понедельник"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E1BF4CB0-6C89-49F9-8AB3-EAE6C2A9D17C status=failed started=2026-12-03T17:34:34Z finished=2026-12-03T17:34:49Z
json_attempt_id=E1BF4CB0-6C89-49F9-8AB3-EAE6C2A9D17C json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15368.9 ms
load=0.0 ms prefill=7493.5 ms
first_token=7576.6 ms generation=7832.8 ms total_runtime=15343.2 ms
json_decode=0.3 ms validation=14.4 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=510 output_tokens=40
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:34:34Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:34:34Z rss_mb=684 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:34:34Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:34:42Z rss_mb=664 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:34:42Z rss_mb=664 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:34:49Z rss_mb=686 footprint_mb=211 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Unsupported temporal expression: в 10 или в 12")

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить маме",
 "dateText": "Завтра",
 "timeText": "в 10 или в 12"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E885A08E-F7BF-4C12-A725-1C246B70F376 status=failed started=2026-12-03T17:34:49Z finished=2026-12-03T17:35:06Z
json_attempt_id=E885A08E-F7BF-4C12-A725-1C246B70F376 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16215.3 ms
load=0.0 ms prefill=7405.4 ms
first_token=7485.6 ms generation=8719.9 ms total_runtime=16186.5 ms
json_decode=1.7 ms validation=16.1 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=515 output_tokens=45
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:34:49Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:34:49Z rss_mb=684 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:34:49Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:34:57Z rss_mb=665 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:34:57Z rss_mb=665 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:35:06Z rss_mb=687 footprint_mb=212 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## today_past_clock: SAFE_REJECTION

Input: Сегодня в 10 утра купить хлеб

Normalized: Сегодня в 10 утра купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "Сегодня в 10 утра купить хлеб",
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
 "actionText": "купить хлеб",
 "dateText": "Сегодня",
 "timeText": "в 10 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C6AD4068-F941-445F-97A9-BDA5B97B079E status=failed started=2026-12-03T17:35:06Z finished=2026-12-03T17:35:20Z
json_attempt_id=C6AD4068-F941-445F-97A9-BDA5B97B079E json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14315.6 ms
load=0.0 ms prefill=7545.5 ms
first_token=7636.6 ms generation=6725.9 ms total_runtime=14290.1 ms
json_decode=0.3 ms validation=13.6 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=506 output_tokens=36
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:35:06Z rss_mb=686 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:35:06Z rss_mb=686 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:35:06Z rss_mb=686 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:35:13Z rss_mb=659 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:35:13Z rss_mb=659 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:35:20Z rss_mb=688 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## invalid_hour: SAFE_REJECTION

Input: Завтра в 25:00 купить хлеб

Normalized: Завтра в 25:00 купить хлеб

Expected:
```json
{
  "errorCodes" : [
    "date_invalid"
  ],
  "normalizedText" : "Завтра в 25:00 купить хлеб",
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
 "actionText": "купить хлеб",
 "dateText": "Завтра",
 "timeText": "в 25:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C3704EF7-0072-4C8C-8B58-2E68AF6A2BD3 status=failed started=2026-12-03T17:35:20Z finished=2026-12-03T17:35:35Z
json_attempt_id=C3704EF7-0072-4C8C-8B58-2E68AF6A2BD3 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14841.5 ms
load=0.0 ms prefill=7398.5 ms
first_token=7476.5 ms generation=7409.4 ms total_runtime=14818.3 ms
json_decode=0.2 ms validation=11.2 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=509 output_tokens=39
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:35:20Z rss_mb=686 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:35:20Z rss_mb=686 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:35:20Z rss_mb=686 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:35:27Z rss_mb=667 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:35:27Z rss_mb=667 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:35:35Z rss_mb=688 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## absolute_relative_conflict: SAFE_REJECTION

Input: Напомни завтра в 12:00 через 45 минут позвонить Кире

Normalized: Напомни завтра в 12:00 через 45 минут позвонить Кире

Expected:
```json
{
  "errorCodes" : [
    "parameters_conflict",
    "request_incomplete"
  ],
  "normalizedText" : "Напомни завтра в 12:00 через 45 минут позвонить Кире",
  "outcome" : "rejection"
}
```
Actual:
```json
null
```
Error: ContractError(code: "parameters_conflict", detail: "Overlapping spans")

Differences: none

Original generation (before Swift normalization):
```json
{
 "actionText": "позвонить Кире",
 "dateText": "завтра в 12:00 через 45 минут",
 "timeText": "в 12:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D1AA0BCA-37EE-4753-A823-02A7B46A55D5 status=failed started=2026-12-03T17:35:35Z finished=2026-12-03T17:35:55Z
json_attempt_id=D1AA0BCA-37EE-4753-A823-02A7B46A55D5 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=19734.3 ms
load=0.0 ms prefill=8644.2 ms
first_token=8726.9 ms generation=11062.7 ms total_runtime=19717.8 ms
json_decode=0.3 ms validation=3.6 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=520 output_tokens=56
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:35:35Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:35:35Z rss_mb=687 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:35:35Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:35:43Z rss_mb=660 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:35:43Z rss_mb=660 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:35:55Z rss_mb=688 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## past_named_day: FALSE_REJECTION

Input: 30 ноября купить молока

Normalized: 30 ноября купить молока

Expected:
```json
{
  "errorCodes" : [
    "date_past"
  ],
  "normalizedText" : "30 ноября купить молока",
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
 "actionText": "купить молоко",
 "dateText": "30 ноября"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=69E10FF5-1C37-472C-825A-38D5982D9861 status=failed started=2026-12-03T17:35:55Z finished=2026-12-03T17:36:07Z
json_attempt_id=69E10FF5-1C37-472C-825A-38D5982D9861 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=12151.5 ms
load=0.0 ms prefill=7442.6 ms
first_token=7531.6 ms generation=4676.2 ms total_runtime=12140.5 ms
json_decode=0.3 ms validation=2.7 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=502 output_tokens=25
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:35:55Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:35:55Z rss_mb=687 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:35:55Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:36:02Z rss_mb=667 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:36:02Z rss_mb=667 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:36:07Z rss_mb=688 footprint_mb=212 available_mb=unavailable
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
 "actionText": "купить хлеб",
 "dateText": "14 марта 2027 года",
 "timeText": "в 02:30"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=063DDB79-94D8-4578-A74B-A45095946EA5 status=failed started=2026-12-03T17:36:07Z finished=2026-12-03T17:36:23Z
json_attempt_id=063DDB79-94D8-4578-A74B-A45095946EA5 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=16253.0 ms
load=0.0 ms prefill=7711.0 ms
first_token=7815.8 ms generation=8482.2 ms total_runtime=16223.7 ms
json_decode=0.2 ms validation=17.0 ms
system_tokens=439 fixed_prompt_tokens=497 text_budget_tokens=1039 input_limit=1536
input_tokens=516 output_tokens=45
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:36:07Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:36:07Z rss_mb=687 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:36:07Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:36:14Z rss_mb=668 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:36:14Z rss_mb=668 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T17:36:23Z rss_mb=689 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## conversational_prefix: FALSE_REJECTION

Input: Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

Normalized: Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

Expected:
```json
{
  "draft" : {
    "alarm" : true,
    "calendar" : true,
    "date" : "2026-12-02T15:00:00Z",
    "precision" : "time",
    "title" : "Забрать посылку"
  },
  "normalizedText" : "Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку",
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
 "actionText": "помнить",
 "dateText": "завтра",
 "timeText": "в 18:00"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0BBA2403-307A-4450-BC7D-AE3A878F4865 status=failed started=2026-12-03T17:36:23Z finished=2026-12-03T17:36:39Z
json_attempt_id=0BBA2403-307A-4450-BC7D-AE3A878F4865 json_is_current=true
engine=Local LLM stage=semanticValidation code=span_ungrounded
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=15680.1 ms
load=0.0 ms prefill=7819.7 ms
first_token=7922.4 ms generation=7807.0 ms total_runtime=15665.2 ms
json_decode=0.4 ms validation=3.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=520 output_tokens=38
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:36:23Z rss_mb=688 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:36:23Z rss_mb=688 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:36:23Z rss_mb=688 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:36:31Z rss_mb=668 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:36:31Z rss_mb=668 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T17:36:39Z rss_mb=689 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_middle_action: PASS

Input: Купить завтра молока в 10 утра

Normalized: Купить завтра молока в 10 утра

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
  "normalizedText" : "Купить завтра молока в 10 утра",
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
 "actionText": "Купить молока",
 "dateText": "завтра",
 "timeText": "в 10 утра"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=189C7EC5-4A35-4FB4-BDDA-1AB59DA428EF status=success started=2026-12-03T17:36:39Z finished=2026-12-03T17:36:53Z
json_attempt_id=189C7EC5-4A35-4FB4-BDDA-1AB59DA428EF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v3 grammar_profile=spans-v3 sampler=greedy
request_total=14295.8 ms
load=0.0 ms prefill=7471.5 ms
first_token=7549.7 ms generation=6787.4 ms total_runtime=14270.6 ms
json_decode=0.3 ms validation=13.3 ms
system_tokens=439 fixed_prompt_tokens=496 text_budget_tokens=1040 input_limit=1536
input_tokens=505 output_tokens=36
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:36:39Z rss_mb=688 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T17:36:39Z rss_mb=688 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T17:36:39Z rss_mb=688 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T17:36:46Z rss_mb=668 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:36:46Z rss_mb=668 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T17:36:53Z rss_mb=690 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
