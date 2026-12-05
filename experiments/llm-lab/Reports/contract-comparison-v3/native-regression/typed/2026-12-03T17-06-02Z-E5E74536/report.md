# LLM Lab 2026-12-03T17-06-02Z-E5E74536

Contract: typed-v3. Fixed contexts; exact final draft comparison.

Correct: 17/51 (33.3%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 11 |
| SAFE_REJECTION | 6 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 30 |
| UNEXPECTED_SUCCESS | 4 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 51/51. Runtime mean: 20800.3 ms; median: 20610.4 ms; p95 (nearest rank): 24420.8 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 3 | 3 |
| calendar | 2 | 3 |
| clock | 0 | 2 |
| conversational | 0 | 1 |
| day_only | 0 | 1 |
| invalid | 3 | 6 |
| midnight | 1 | 2 |
| preferences | 3 | 5 |
| relative | 0 | 3 |
| repeat | 0 | 6 |
| speech_spacing | 1 | 4 |
| timezone | 0 | 1 |
| undated | 3 | 3 |
| weekly | 0 | 8 |
| word_order | 1 | 3 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| undated_call | PASS |
| undated_clean | PASS |
| tomorrow_milk_late_clock | WRONG_ACCEPTANCE |
| tomorrow_bread_early_clock | WRONG_ACCEPTANCE |
| speech_spaced_noon | WRONG_ACCEPTANCE |
| speech_clean_noon | WRONG_ACCEPTANCE |
| speech_spaced_nine_thirty | WRONG_ACCEPTANCE |
| speech_spaced_fourteen | PASS |
| day_after_tomorrow | WRONG_ACCEPTANCE |
| today_future | PASS |
| clock_evening_alarm | WRONG_ACCEPTANCE |
| clock_morning_rollover | WRONG_ACCEPTANCE |
| midnight_rollover | PASS |
| midnight_tomorrow | WRONG_ACCEPTANCE |
| december_day | WRONG_ACCEPTANCE |
| december_exact | PASS |
| relative_45 | WRONG_ACCEPTANCE |
| relative_ten_words | WRONG_ACCEPTANCE |
| relative_hour | WRONG_ACCEPTANCE |
| weekly_monday | WRONG_ACCEPTANCE |
| weekly_tuesday | WRONG_ACCEPTANCE |
| weekly_wednesday | WRONG_ACCEPTANCE |
| weekly_thursday | WRONG_ACCEPTANCE |
| weekly_friday | WRONG_ACCEPTANCE |
| weekly_saturday | WRONG_ACCEPTANCE |
| weekly_sunday_noon | WRONG_ACCEPTANCE |
| weekly_multiple | WRONG_ACCEPTANCE |
| daily_nine | WRONG_ACCEPTANCE |
| every_three_days | WRONG_ACCEPTANCE |
| every_two_weeks | WRONG_ACCEPTANCE |
| monthly_fifth | WRONG_ACCEPTANCE |
| every_two_hours | WRONG_ACCEPTANCE |
| every_five_minutes | WRONG_ACCEPTANCE |
| tomorrow_alarm_off | PASS |
| clock_calendar_off | PASS |
| day_alarm_off | PASS |
| day_no_calendar_available | WRONG_ACCEPTANCE |
| explicit_calendar_on | WRONG_ACCEPTANCE |
| invalid_february | UNEXPECTED_SUCCESS |
| zero_relative | SAFE_REJECTION |
| zero_repeat | SAFE_REJECTION |
| unsupported_ordinal_weekday | SAFE_REJECTION |
| two_clock_ambiguity | SAFE_REJECTION |
| today_past_clock | SAFE_REJECTION |
| invalid_hour | UNEXPECTED_SUCCESS |
| absolute_relative_conflict | SAFE_REJECTION |
| past_named_day | UNEXPECTED_SUCCESS |
| dst_missing_wall_clock | UNEXPECTED_SUCCESS |
| conversational_prefix | WRONG_ACCEPTANCE |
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
 "title": "Сходить в магазин",
 "schedule": {
 "type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1FFC469A-595B-4CB7-AFE6-1902FAEB26E0 status=success started=2026-12-03T17:06:02Z finished=2026-12-03T17:06:21Z
json_attempt_id=1FFC469A-595B-4CB7-AFE6-1902FAEB26E0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19593.9 ms
load=788.5 ms prefill=11200.6 ms
first_token=12671.3 ms generation=6964.5 ms total_runtime=19543.7 ms
json_decode=1.7 ms validation=10.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=618 output_tokens=28
resident_mb=753 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T17:06:02Z rss_mb=12 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T17:06:03Z rss_mb=676 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T17:06:03Z rss_mb=721 footprint_mb=142 available_mb=unavailable | before_prefill@2026-12-03T17:06:03Z rss_mb=721 footprint_mb=142 available_mb=unavailable | after_prefill@2026-12-03T17:06:14Z rss_mb=714 footprint_mb=187 available_mb=unavailable | generation_0@2026-12-03T17:06:14Z rss_mb=714 footprint_mb=187 available_mb=unavailable | after_generation@2026-12-03T17:06:21Z rss_mb=753 footprint_mb=196 available_mb=unavailable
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
 "title": "Позвонить маме",
 "schedule": {
 "type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CA737FF0-BB49-427B-9105-A7B426A0FCAF status=success started=2026-12-03T17:06:21Z finished=2026-12-03T17:06:42Z
json_attempt_id=CA737FF0-BB49-427B-9105-A7B426A0FCAF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20647.9 ms
load=0.0 ms prefill=13238.1 ms
first_token=13356.6 ms generation=7345.4 ms total_runtime=20610.4 ms
json_decode=0.6 ms validation=14.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=621 output_tokens=31
resident_mb=752 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:06:21Z rss_mb=752 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T17:06:21Z rss_mb=752 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T17:06:21Z rss_mb=752 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T17:06:34Z rss_mb=643 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T17:06:34Z rss_mb=643 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T17:06:42Z rss_mb=707 footprint_mb=198 available_mb=unavailable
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
 "title": "Убрать комнату",
 "schedule": {
 "type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B08FCDC9-9CC3-45D6-A288-D6B663264B20 status=success started=2026-12-03T17:06:42Z finished=2026-12-03T17:06:57Z
json_attempt_id=B08FCDC9-9CC3-45D6-A288-D6B663264B20 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=15448.7 ms
load=0.0 ms prefill=10005.0 ms
first_token=10128.5 ms generation=5376.7 ms total_runtime=15430.6 ms
json_decode=0.3 ms validation=6.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=617 output_tokens=27
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:06:42Z rss_mb=706 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T17:06:42Z rss_mb=706 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T17:06:42Z rss_mb=719 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T17:06:52Z rss_mb=692 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:06:52Z rss_mb=692 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:06:57Z rss_mb=721 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_milk_late_clock: WRONG_ACCEPTANCE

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
  "title" : "Напомни мне завтра купить молока в 10 утра"
}
```
Error: none

Differences: title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра

Original generation (before Swift normalization):
```json
{
 "title": "Напомни мне завтра купить молока в 10 утра",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=44C9FBCF-6072-4241-8AFE-4C6E5FEDC49C status=success started=2026-12-03T17:06:57Z finished=2026-12-03T17:07:19Z
json_attempt_id=44C9FBCF-6072-4241-8AFE-4C6E5FEDC49C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21945.9 ms
load=0.0 ms prefill=10599.0 ms
first_token=10694.8 ms generation=11305.8 ms total_runtime=21920.1 ms
json_decode=3.8 ms validation=10.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=57
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:06:57Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:06:57Z rss_mb=720 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:06:57Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:07:08Z rss_mb=690 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:07:08Z rss_mb=690 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:07:19Z rss_mb=721 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_bread_early_clock: WRONG_ACCEPTANCE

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T07:00:00Z",
  "precision" : "time",
  "title" : "Напомни завтра в 10 утра купить хлеб"
}
```
Error: none

Differences: title: expected=Купить хлеб, actual=Напомни завтра в 10 утра купить хлеб

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 10 утра купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E693161F-95C1-4232-9917-89AA7D14D09D status=success started=2026-12-03T17:07:19Z finished=2026-12-03T17:07:40Z
json_attempt_id=E693161F-95C1-4232-9917-89AA7D14D09D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21057.7 ms
load=0.0 ms prefill=10079.7 ms
first_token=10160.1 ms generation=10947.4 ms total_runtime=21038.6 ms
json_decode=0.4 ms validation=7.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=625 output_tokens=55
resident_mb=721 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:07:19Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:07:19Z rss_mb=720 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:07:19Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:07:29Z rss_mb=700 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:07:29Z rss_mb=700 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:07:40Z rss_mb=721 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: WRONG_ACCEPTANCE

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
  "title" : "Напомни завтра в 12:00 позвонить Кире"
}
```
Error: none

Differences: title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 12:00 позвонить Кире",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "12:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A2B92DF1-394C-413C-8F9B-8B36159C29EB status=success started=2026-12-03T17:07:40Z finished=2026-12-03T17:08:03Z
json_attempt_id=A2B92DF1-394C-413C-8F9B-8B36159C29EB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23114.2 ms
load=0.0 ms prefill=9706.0 ms
first_token=9793.5 ms generation=13365.0 ms total_runtime=23095.1 ms
json_decode=1.4 ms validation=8.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=632 output_tokens=62
resident_mb=720 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:07:40Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:07:40Z rss_mb=720 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:07:40Z rss_mb=720 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:07:50Z rss_mb=693 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:07:50Z rss_mb=693 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:08:03Z rss_mb=706 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_clean_noon: WRONG_ACCEPTANCE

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
  "title" : "Напомни завтра в 12:00 позвонить Кире"
}
```
Error: none

Differences: title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 12:00 позвонить Кире",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "12:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=11DB08EC-36B4-410A-8EAD-87AA0E75B361 status=success started=2026-12-03T17:08:04Z finished=2026-12-03T17:08:29Z
json_attempt_id=11DB08EC-36B4-410A-8EAD-87AA0E75B361 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=24449.2 ms
load=0.0 ms prefill=9888.3 ms
first_token=9989.2 ms generation=14500.5 ms total_runtime=24420.8 ms
json_decode=0.6 ms validation=6.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=632 output_tokens=62
resident_mb=706 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:08:04Z rss_mb=706 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:08:04Z rss_mb=706 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:08:04Z rss_mb=713 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:08:14Z rss_mb=699 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:08:14Z rss_mb=699 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:08:29Z rss_mb=683 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_nine_thirty: WRONG_ACCEPTANCE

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
  "title" : "Завтра в 9:30 позвонить маме"
}
```
Error: none

Differences: title: expected=Позвонить маме, actual=Завтра в 9:30 позвонить маме

Original generation (before Swift normalization):
```json
{
 "title": "Завтра в 9:30 позвонить маме",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "09:30"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1E2B8F28-D31A-42F2-9291-EDBA95ADC56F status=success started=2026-12-03T17:08:29Z finished=2026-12-03T17:08:51Z
json_attempt_id=1E2B8F28-D31A-42F2-9291-EDBA95ADC56F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22402.9 ms
load=0.0 ms prefill=10401.9 ms
first_token=10484.5 ms generation=11969.6 ms total_runtime=22386.1 ms
json_decode=0.4 ms validation=6.6 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=60
resident_mb=691 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:08:29Z rss_mb=682 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T17:08:29Z rss_mb=682 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T17:08:29Z rss_mb=682 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T17:08:39Z rss_mb=670 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T17:08:39Z rss_mb=670 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T17:08:51Z rss_mb=691 footprint_mb=199 available_mb=unavailable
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
 "title": "Проверить почту",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "14:05"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BBAD1B6E-A2C4-4341-9A98-DE61F4033D4B status=success started=2026-12-03T17:08:51Z finished=2026-12-03T17:09:11Z
json_attempt_id=BBAD1B6E-A2C4-4341-9A98-DE61F4033D4B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19445.6 ms
load=0.0 ms prefill=10285.8 ms
first_token=10380.1 ms generation=9120.1 ms total_runtime=19428.4 ms
json_decode=0.4 ms validation=8.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=48
resident_mb=692 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:08:51Z rss_mb=689 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:08:51Z rss_mb=689 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:08:51Z rss_mb=690 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:09:01Z rss_mb=663 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T17:09:01Z rss_mb=663 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T17:09:11Z rss_mb=692 footprint_mb=199 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_after_tomorrow: WRONG_ACCEPTANCE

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T15:00:00Z",
  "precision" : "time",
  "title" : "Послезавтра в 18:00 забрать посылку"
}
```
Error: none

Differences: title: expected=Забрать посылку, actual=Послезавтра в 18:00 забрать посылку; date: expected=Optional(2026-12-03 15:00:00 +0000), actual=Optional(2026-12-02 15:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "Послезавтра в 18:00 забрать посылку",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "18:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=507F9A7D-E268-42F8-BA32-75904F6E2F3B status=success started=2026-12-03T17:09:11Z finished=2026-12-03T17:09:33Z
json_attempt_id=507F9A7D-E268-42F8-BA32-75904F6E2F3B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22536.2 ms
load=0.0 ms prefill=9811.7 ms
first_token=9911.6 ms generation=12676.8 ms total_runtime=22520.3 ms
json_decode=0.4 ms validation=6.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=631 output_tokens=62
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:09:11Z rss_mb=691 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T17:09:11Z rss_mb=691 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T17:09:11Z rss_mb=691 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T17:09:20Z rss_mb=671 footprint_mb=197 available_mb=unavailable | generation_0@2026-12-03T17:09:20Z rss_mb=671 footprint_mb=197 available_mb=unavailable | after_generation@2026-12-03T17:09:33Z rss_mb=693 footprint_mb=199 available_mb=unavailable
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
 "title": "Позвонить маме",
 "schedule": {
 "type": "once",
 "day": "today",
 "time": "18:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=80DE9D6C-5DA3-4978-9572-68784E377892 status=success started=2026-12-03T17:09:33Z finished=2026-12-03T17:09:53Z
json_attempt_id=80DE9D6C-5DA3-4978-9572-68784E377892 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20274.7 ms
load=0.0 ms prefill=10026.6 ms
first_token=10127.5 ms generation=10213.5 ms total_runtime=20258.3 ms
json_decode=0.4 ms validation=7.6 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=51
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:09:33Z rss_mb=692 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T17:09:33Z rss_mb=692 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T17:09:33Z rss_mb=692 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T17:09:43Z rss_mb=660 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T17:09:43Z rss_mb=660 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T17:09:53Z rss_mb=693 footprint_mb=200 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_evening_alarm: WRONG_ACCEPTANCE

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
  "title" : "Поставь будильник на 8 вечера"
}
```
Error: none

Differences: title: expected=Будильник, actual=Поставь будильник на 8 вечера

Original generation (before Swift normalization):
```json
{
 "title": "Поставь будильник на 8 вечера",
 "schedule": {
 "type": "once",
 "time": "20:00"
},
"alarm": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=13538937-9330-4B89-A23E-01DBFB6006C0 status=success started=2026-12-03T17:09:53Z finished=2026-12-03T17:10:14Z
json_attempt_id=13538937-9330-4B89-A23E-01DBFB6006C0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20173.4 ms
load=0.0 ms prefill=10110.3 ms
first_token=10207.5 ms generation=10022.6 ms total_runtime=20153.0 ms
json_decode=0.4 ms validation=9.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=624 output_tokens=50
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:09:53Z rss_mb=691 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:09:53Z rss_mb=691 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:09:53Z rss_mb=691 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:10:04Z rss_mb=665 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T17:10:04Z rss_mb=665 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T17:10:14Z rss_mb=693 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## clock_morning_rollover: WRONG_ACCEPTANCE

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
  "date" : "2026-12-01T15:00:00Z",
  "precision" : "time",
  "title" : "Позвонить маме"
}
```
Error: none

Differences: date: expected=Optional(2026-12-02 05:00:00 +0000), actual=Optional(2026-12-01 15:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "Позвонить маме",
 "schedule": {
 "type": "once",
 "time": "18:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=22F17433-34A6-49F6-AA7A-D2376182D2F3 status=success started=2026-12-03T17:10:14Z finished=2026-12-03T17:10:32Z
json_attempt_id=22F17433-34A6-49F6-AA7A-D2376182D2F3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18215.9 ms
load=0.0 ms prefill=9738.1 ms
first_token=9820.4 ms generation=8442.8 ms total_runtime=18193.8 ms
json_decode=0.3 ms validation=10.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=624 output_tokens=43
resident_mb=695 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:10:14Z rss_mb=692 footprint_mb=199 available_mb=unavailable | after_context_ready@2026-12-03T17:10:14Z rss_mb=692 footprint_mb=199 available_mb=unavailable | before_prefill@2026-12-03T17:10:14Z rss_mb=692 footprint_mb=199 available_mb=unavailable | after_prefill@2026-12-03T17:10:23Z rss_mb=672 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T17:10:23Z rss_mb=672 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T17:10:32Z rss_mb=695 footprint_mb=201 available_mb=unavailable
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
 "title": "Проверить прибор",
 "schedule": {
 "type": "once",
 "time": "00:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=35618B44-3C1F-4257-AB4C-653D36174B23 status=success started=2026-12-03T17:10:32Z finished=2026-12-03T17:10:49Z
json_attempt_id=35618B44-3C1F-4257-AB4C-653D36174B23 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17290.8 ms
load=0.0 ms prefill=9648.9 ms
first_token=9734.9 ms generation=7601.4 ms total_runtime=17262.9 ms
json_decode=0.4 ms validation=8.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=39
resident_mb=694 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:10:32Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:10:32Z rss_mb=693 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:10:32Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:10:42Z rss_mb=666 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:10:42Z rss_mb=666 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:10:49Z rss_mb=694 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## midnight_tomorrow: WRONG_ACCEPTANCE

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
  "date" : "2026-12-01T20:59:00Z",
  "precision" : "time",
  "title" : "Проверить прибор"
}
```
Error: none

Differences: date: expected=Optional(2026-12-01 21:00:00 +0000), actual=Optional(2026-12-01 20:59:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "Проверить прибор",
 "schedule": {
 "type": "once",
 "day": "today",
 "time": "23:59"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C65AA8CC-48F1-46A1-AFA2-3F7CE5E0F767 status=success started=2026-12-03T17:10:49Z finished=2026-12-03T17:11:08Z
json_attempt_id=C65AA8CC-48F1-46A1-AFA2-3F7CE5E0F767 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18700.8 ms
load=0.0 ms prefill=9552.9 ms
first_token=9653.4 ms generation=9107.0 ms total_runtime=18683.0 ms
json_decode=0.4 ms validation=8.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=622 output_tokens=46
resident_mb=694 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:10:49Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:10:49Z rss_mb=693 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:10:49Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:10:59Z rss_mb=670 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T17:10:59Z rss_mb=670 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T17:11:08Z rss_mb=694 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## december_day: WRONG_ACCEPTANCE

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
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "3 декабря купить молока"
}
```
Error: none

Differences: title: expected=Купить молока, actual=3 декабря купить молока; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "3 декабря купить молока",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=704C53E1-8D35-4555-99BB-5F55CCADC629 status=success started=2026-12-03T17:11:08Z finished=2026-12-03T17:11:25Z
json_attempt_id=704C53E1-8D35-4555-99BB-5F55CCADC629 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=17221.3 ms
load=0.0 ms prefill=10142.7 ms
first_token=10257.3 ms generation=7045.1 ms total_runtime=17205.6 ms
json_decode=0.3 ms validation=6.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=618 output_tokens=36
resident_mb=693 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:11:08Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:11:08Z rss_mb=693 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:11:08Z rss_mb=693 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:11:18Z rss_mb=651 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:11:18Z rss_mb=651 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:11:25Z rss_mb=692 footprint_mb=202 available_mb=unavailable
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
 "title": "Купить подарки",
 "schedule": {
 "type": "once",
 "day": "2026-12-25",
 "time": "14:30"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1B897F46-82F2-43CA-9A65-3641FCAD75F9 status=success started=2026-12-03T17:11:25Z finished=2026-12-03T17:11:46Z
json_attempt_id=1B897F46-82F2-43CA-9A65-3641FCAD75F9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21334.2 ms
load=0.0 ms prefill=9743.4 ms
first_token=9839.3 ms generation=11537.9 ms total_runtime=21303.5 ms
json_decode=7.4 ms validation=14.2 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=55
resident_mb=691 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:11:25Z rss_mb=691 footprint_mb=200 available_mb=unavailable | after_context_ready@2026-12-03T17:11:25Z rss_mb=691 footprint_mb=200 available_mb=unavailable | before_prefill@2026-12-03T17:11:25Z rss_mb=691 footprint_mb=200 available_mb=unavailable | after_prefill@2026-12-03T17:11:35Z rss_mb=664 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:11:35Z rss_mb=664 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:11:46Z rss_mb=683 footprint_mb=205 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: WRONG_ACCEPTANCE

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
  "title" : "Через 45 минут проверить духовку"
}
```
Error: none

Differences: title: expected=Проверить духовку, actual=Через 45 минут проверить духовку

Original generation (before Swift normalization):
```json
{
 "title": "Через 45 минут проверить духовку",
 "schedule": {
 "type": "after",
 "minutes": 45
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D54937CD-A68F-4498-90E7-61FF86170E09 status=success started=2026-12-03T17:11:46Z finished=2026-12-03T17:12:05Z
json_attempt_id=D54937CD-A68F-4498-90E7-61FF86170E09 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18667.6 ms
load=0.0 ms prefill=10342.0 ms
first_token=10440.3 ms generation=8285.5 ms total_runtime=18644.8 ms
json_decode=0.3 ms validation=9.0 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=41
resident_mb=692 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:11:46Z rss_mb=672 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:11:46Z rss_mb=672 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:11:46Z rss_mb=672 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:11:57Z rss_mb=656 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:11:57Z rss_mb=656 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:12:05Z rss_mb=692 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_ten_words: WRONG_ACCEPTANCE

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
  "title" : "Напомни через десять минут позвонить маме"
}
```
Error: none

Differences: title: expected=Позвонить маме, actual=Напомни через десять минут позвонить маме

Original generation (before Swift normalization):
```json
{
 "title": "Напомни через десять минут позвонить маме",
 "schedule": {
 "type": "after",
 "minutes": 10
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1072E5EA-3930-4FEC-B7F3-477830E8C881 status=success started=2026-12-03T17:12:05Z finished=2026-12-03T17:12:25Z
json_attempt_id=1072E5EA-3930-4FEC-B7F3-477830E8C881 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19555.7 ms
load=0.0 ms prefill=10204.5 ms
first_token=10329.3 ms generation=9307.0 ms total_runtime=19532.6 ms
json_decode=0.3 ms validation=10.1 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=44
resident_mb=691 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:12:05Z rss_mb=691 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:12:05Z rss_mb=691 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:12:05Z rss_mb=691 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:12:15Z rss_mb=651 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:12:15Z rss_mb=651 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:12:25Z rss_mb=686 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_hour: WRONG_ACCEPTANCE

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-01T10:00:00Z",
  "precision" : "time",
  "title" : "Через час проверить почту"
}
```
Error: none

Differences: title: expected=Проверить почту, actual=Через час проверить почту

Original generation (before Swift normalization):
```json
{
 "title": "Через час проверить почту",
 "schedule": {
 "type": "after",
 "minutes": 60
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7236AE8B-679A-41EB-9486-77977356B48C status=success started=2026-12-03T17:12:25Z finished=2026-12-03T17:12:42Z
json_attempt_id=7236AE8B-679A-41EB-9486-77977356B48C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=16883.5 ms
load=0.0 ms prefill=9539.3 ms
first_token=9625.8 ms generation=7306.1 ms total_runtime=16863.0 ms
json_decode=0.3 ms validation=9.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=619 output_tokens=37
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:12:25Z rss_mb=685 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:12:25Z rss_mb=685 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:12:25Z rss_mb=685 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:12:34Z rss_mb=665 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T17:12:34Z rss_mb=665 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T17:12:42Z rss_mb=686 footprint_mb=202 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_monday: WRONG_ACCEPTANCE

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
{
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
  "title" : "Каждый понедельник в 8 утра надеть штаны"
}
```
Error: none

Differences: title: expected=Надеть штаны, actual=Каждый понедельник в 8 утра надеть штаны

Original generation (before Swift normalization):
```json
{
 "title": "Каждый понедельник в 8 утра надеть штаны",
 "schedule": {
 "type": "weekly",
 "days": [
 "monday"
 ],
 "time": "08:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B6190DE3-5D86-4AD2-ADD8-32659A81FC52 status=success started=2026-12-03T17:12:42Z finished=2026-12-03T17:13:05Z
json_attempt_id=B6190DE3-5D86-4AD2-ADD8-32659A81FC52 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23043.3 ms
load=0.0 ms prefill=10094.9 ms
first_token=10189.3 ms generation=12875.9 ms total_runtime=22996.5 ms
json_decode=2.8 ms validation=28.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=63
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:12:42Z rss_mb=684 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T17:12:42Z rss_mb=684 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T17:12:42Z rss_mb=685 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T17:12:52Z rss_mb=663 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:12:52Z rss_mb=663 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T17:13:05Z rss_mb=687 footprint_mb=204 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_tuesday: WRONG_ACCEPTANCE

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
  "date" : "2026-12-04T11:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Каждый вторник в 14:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждый вторник в 14:00 поливать цветы; date: expected=Optional(2026-12-01 11:00:00 +0000), actual=Optional(2026-12-04 11:00:00 +0000); recurrence.weekdays: expected=[3], actual=[6]

Original generation (before Swift normalization):
```json
{
 "title": "Каждый вторник в 14:00 поливать цветы",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "14:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=69A3BD3D-C9E8-4235-8809-EE3E4DDB303B status=success started=2026-12-03T17:13:05Z finished=2026-12-03T17:13:27Z
json_attempt_id=69A3BD3D-C9E8-4235-8809-EE3E4DDB303B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22563.8 ms
load=0.0 ms prefill=9673.6 ms
first_token=9759.7 ms generation=12852.0 ms total_runtime=22541.9 ms
json_decode=0.4 ms validation=10.1 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=628 output_tokens=65
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:13:05Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T17:13:05Z rss_mb=685 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T17:13:05Z rss_mb=685 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T17:13:14Z rss_mb=666 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T17:13:14Z rss_mb=666 footprint_mb=202 available_mb=unavailable | generation_64@2026-12-03T17:13:27Z rss_mb=689 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:13:27Z rss_mb=689 footprint_mb=206 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_wednesday: WRONG_ACCEPTANCE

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
  "date" : "2026-12-04T17:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Каждую среду в 20:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждую среду в 20:00 поливать цветы; date: expected=Optional(2026-12-02 17:00:00 +0000), actual=Optional(2026-12-04 17:00:00 +0000); recurrence.weekdays: expected=[4], actual=[6]

Original generation (before Swift normalization):
```json
{
 "title": "Каждую среду в 20:00 поливать цветы",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "20:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=273350F0-A94B-402B-BF6F-8ED753FDA3E0 status=success started=2026-12-03T17:13:27Z finished=2026-12-03T17:13:51Z
json_attempt_id=273350F0-A94B-402B-BF6F-8ED753FDA3E0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23442.1 ms
load=0.0 ms prefill=10596.2 ms
first_token=10691.8 ms generation=12806.0 ms total_runtime=23421.8 ms
json_decode=0.4 ms validation=9.0 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=64
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:13:27Z rss_mb=687 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T17:13:27Z rss_mb=687 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T17:13:27Z rss_mb=687 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T17:13:38Z rss_mb=660 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T17:13:38Z rss_mb=660 footprint_mb=203 available_mb=unavailable | generation_64@2026-12-03T17:13:51Z rss_mb=689 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:13:51Z rss_mb=689 footprint_mb=206 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_thursday: WRONG_ACCEPTANCE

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
  "date" : "2026-12-04T15:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Каждый четверг в 18:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждый четверг в 18:00 поливать цветы; date: expected=Optional(2026-12-03 15:00:00 +0000), actual=Optional(2026-12-04 15:00:00 +0000); recurrence.weekdays: expected=[5], actual=[6]

Original generation (before Swift normalization):
```json
{
 "title": "Каждый четверг в 18:00 поливать цветы",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "18:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=51B5604E-C9E0-4F8F-9B35-023BF13B38D7 status=success started=2026-12-03T17:13:51Z finished=2026-12-03T17:14:14Z
json_attempt_id=51B5604E-C9E0-4F8F-9B35-023BF13B38D7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23079.1 ms
load=0.0 ms prefill=10113.2 ms
first_token=10199.9 ms generation=12932.1 ms total_runtime=23057.3 ms
json_decode=0.4 ms validation=9.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=628 output_tokens=65
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:13:51Z rss_mb=687 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T17:13:51Z rss_mb=687 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T17:13:51Z rss_mb=687 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T17:14:01Z rss_mb=657 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T17:14:01Z rss_mb=657 footprint_mb=204 available_mb=unavailable | generation_64@2026-12-03T17:14:13Z rss_mb=681 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T17:14:14Z rss_mb=680 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_friday: WRONG_ACCEPTANCE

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
  "title" : "Каждую пятницу в 20:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждую пятницу в 20:00 поливать цветы

Original generation (before Swift normalization):
```json
{
 "title": "Каждую пятницу в 20:00 поливать цветы",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "20:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F01B25A3-EF9C-493A-9E17-7D96F371C6C5 status=success started=2026-12-03T17:14:14Z finished=2026-12-03T17:14:37Z
json_attempt_id=F01B25A3-EF9C-493A-9E17-7D96F371C6C5 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23057.4 ms
load=0.0 ms prefill=10075.2 ms
first_token=10156.7 ms generation=12948.7 ms total_runtime=23036.2 ms
json_decode=0.4 ms validation=9.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=64
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:14:14Z rss_mb=679 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:14:14Z rss_mb=679 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:14:14Z rss_mb=679 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:14:24Z rss_mb=666 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T17:14:24Z rss_mb=666 footprint_mb=204 available_mb=unavailable | generation_64@2026-12-03T17:14:37Z rss_mb=689 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:14:37Z rss_mb=688 footprint_mb=207 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_saturday: WRONG_ACCEPTANCE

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
  "date" : "2026-12-04T06:00:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 1,
    "unit" : "weekdays",
    "weekdays" : [
      6
    ]
  },
  "title" : "Каждую субботу в 09:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждую субботу в 09:00 поливать цветы; date: expected=Optional(2026-12-05 06:00:00 +0000), actual=Optional(2026-12-04 06:00:00 +0000); recurrence.weekdays: expected=[7], actual=[6]

Original generation (before Swift normalization):
```json
{
 "title": "Каждую субботу в 09:00 поливать цветы",
 "schedule": {
 "type": "weekly",
 "days": [
 "friday"
 ],
 "time": "09:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8A8BBEEE-790E-4324-ADDF-7ECF299266A6 status=success started=2026-12-03T17:14:37Z finished=2026-12-03T17:15:00Z
json_attempt_id=8A8BBEEE-790E-4324-ADDF-7ECF299266A6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22813.3 ms
load=0.0 ms prefill=9995.3 ms
first_token=10082.1 ms generation=12773.2 ms total_runtime=22788.1 ms
json_decode=0.4 ms validation=12.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=64
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:14:37Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:14:37Z rss_mb=687 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:14:37Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:14:47Z rss_mb=668 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T17:14:47Z rss_mb=668 footprint_mb=205 available_mb=unavailable | generation_64@2026-12-03T17:15:00Z rss_mb=689 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:15:00Z rss_mb=688 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: WRONG_ACCEPTANCE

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
  "title" : "Каждое воскресенье в 12:00 позвонить маме"
}
```
Error: none

Differences: title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме

Original generation (before Swift normalization):
```json
{
 "title": "Каждое воскресенье в 12:00 позвонить маме",
 "schedule": {
 "type": "weekly",
 "days": ["sunday"],
 "time": "12:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F091D959-91C1-4742-ADBD-E7D3E4C61621 status=success started=2026-12-03T17:15:00Z finished=2026-12-03T17:15:22Z
json_attempt_id=F091D959-91C1-4742-ADBD-E7D3E4C61621 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22376.8 ms
load=0.0 ms prefill=9742.6 ms
first_token=9856.8 ms generation=12578.9 ms total_runtime=22354.5 ms
json_decode=0.6 ms validation=9.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=631 output_tokens=61
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:15:00Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:15:00Z rss_mb=687 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:15:00Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:15:09Z rss_mb=659 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T17:15:09Z rss_mb=659 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T17:15:22Z rss_mb=688 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: WRONG_ACCEPTANCE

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
  "title" : "Каждый понедельник и пятницу в 09:00 заниматься спортом"
}
```
Error: none

Differences: title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом

Original generation (before Swift normalization):
```json
{
 "title": "Каждый понедельник и пятницу в 09:00 заниматься спортом",
 "schedule": {
 "type": "weekly",
 "days": [
 "monday",
 "friday"
 ],
 "time": "09:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5B0E0A7F-3205-4A55-BEC6-9921C28BB4FC status=success started=2026-12-03T17:15:22Z finished=2026-12-03T17:15:46Z
json_attempt_id=5B0E0A7F-3205-4A55-BEC6-9921C28BB4FC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=24051.1 ms
load=0.0 ms prefill=9527.0 ms
first_token=9615.9 ms generation=14485.2 ms total_runtime=24027.7 ms
json_decode=0.5 ms validation=11.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=629 output_tokens=72
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:15:22Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T17:15:22Z rss_mb=687 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T17:15:22Z rss_mb=687 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T17:15:32Z rss_mb=660 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:15:32Z rss_mb=660 footprint_mb=206 available_mb=unavailable | generation_64@2026-12-03T17:15:45Z rss_mb=689 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:15:46Z rss_mb=689 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## daily_nine: WRONG_ACCEPTANCE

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
  "title" : "Каждый день в 9 утра делать зарядку"
}
```
Error: none

Differences: title: expected=Делать зарядку, actual=Каждый день в 9 утра делать зарядку

Original generation (before Swift normalization):
```json
{
 "title": "Каждый день в 9 утра делать зарядку",
 "schedule": {
 "type": "interval",
 "unit": "days",
 "every": 1,
 "time": "09:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AD6F7618-421D-49BA-BA45-FDF2302CB6E7 status=success started=2026-12-03T17:15:46Z finished=2026-12-03T17:16:08Z
json_attempt_id=AD6F7618-421D-49BA-BA45-FDF2302CB6E7 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=22095.3 ms
load=0.0 ms prefill=9669.8 ms
first_token=9775.1 ms generation=12371.4 ms total_runtime=22071.5 ms
json_decode=2.2 ms validation=9.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=625 output_tokens=63
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:15:46Z rss_mb=687 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:15:46Z rss_mb=687 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:15:46Z rss_mb=687 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:15:56Z rss_mb=660 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:15:56Z rss_mb=660 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:16:08Z rss_mb=689 footprint_mb=208 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_three_days: WRONG_ACCEPTANCE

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
  "title" : "Каждые 3 дня в 09:00 поливать цветы"
}
```
Error: none

Differences: title: expected=Поливать цветы, actual=Каждые 3 дня в 09:00 поливать цветы

Original generation (before Swift normalization):
```json
{
 "title": "Каждые 3 дня в 09:00 поливать цветы",
 "schedule": {
 "type": "interval",
 "unit": "days",
 "every": 3,
 "time": "09:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6A05EA07-D78C-48C1-8BB6-9D9222964E58 status=success started=2026-12-03T17:16:08Z finished=2026-12-03T17:16:31Z
json_attempt_id=6A05EA07-D78C-48C1-8BB6-9D9222964E58 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23237.9 ms
load=0.0 ms prefill=9795.3 ms
first_token=9885.3 ms generation=13404.9 ms total_runtime=23216.3 ms
json_decode=0.5 ms validation=10.1 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=630 output_tokens=68
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:16:08Z rss_mb=688 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:16:08Z rss_mb=688 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:16:08Z rss_mb=688 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:16:18Z rss_mb=661 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:16:18Z rss_mb=661 footprint_mb=206 available_mb=unavailable | generation_64@2026-12-03T17:16:31Z rss_mb=690 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:16:31Z rss_mb=690 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_weeks: WRONG_ACCEPTANCE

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
    "unit" : "days",
    "weekdays" : [

    ]
  },
  "title" : "Проверить отчёт"
}
```
Error: none

Differences: recurrence.unit: expected=weeks, actual=days

Original generation (before Swift normalization):
```json
{
 "title": "Проверить отчёт",
 "schedule": {
 "type": "interval",
 "unit": "days",
 "every": 2,
 "time": "15:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4AC68685-6131-4650-AB7A-F4545245D68B status=success started=2026-12-03T17:16:31Z finished=2026-12-03T17:16:52Z
json_attempt_id=4AC68685-6131-4650-AB7A-F4545245D68B json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20870.4 ms
load=0.0 ms prefill=9934.1 ms
first_token=10026.9 ms generation=10894.1 ms total_runtime=20846.0 ms
json_decode=0.4 ms validation=9.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=630 output_tokens=56
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:16:31Z rss_mb=688 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T17:16:31Z rss_mb=688 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T17:16:31Z rss_mb=689 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T17:16:41Z rss_mb=661 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T17:16:41Z rss_mb=661 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T17:16:52Z rss_mb=688 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## monthly_fifth: WRONG_ACCEPTANCE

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
  "title" : "Пятого числа каждого месяца оплатить счёт"
}
```
Error: none

Differences: title: expected=Оплатить счёт, actual=Пятого числа каждого месяца оплатить счёт

Original generation (before Swift normalization):
```json
{
 "title": "Пятого числа каждого месяца оплатить счёт",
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
attempt_id=1ECD5658-4D55-4466-8804-ED8E43657FFC status=success started=2026-12-03T17:16:52Z finished=2026-12-03T17:17:12Z
json_attempt_id=1ECD5658-4D55-4466-8804-ED8E43657FFC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19904.1 ms
load=0.0 ms prefill=9934.8 ms
first_token=10046.8 ms generation=9916.5 ms total_runtime=19881.5 ms
json_decode=0.4 ms validation=9.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=622 output_tokens=48
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:16:52Z rss_mb=687 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:16:52Z rss_mb=687 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:16:52Z rss_mb=687 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:17:02Z rss_mb=649 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:17:02Z rss_mb=649 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:17:12Z rss_mb=686 footprint_mb=212 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_two_hours: WRONG_ACCEPTANCE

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
  "date" : "2026-12-01T09:02:00Z",
  "precision" : "time",
  "recurrence" : {
    "interval" : 2,
    "unit" : "minutes",
    "weekdays" : [

    ]
  },
  "title" : "Каждые 2 часа проверять прибор"
}
```
Error: none

Differences: title: expected=Проверять прибор, actual=Каждые 2 часа проверять прибор; date: expected=Optional(2026-12-01 11:00:00 +0000), actual=Optional(2026-12-01 09:02:00 +0000); recurrence.unit: expected=hours, actual=minutes

Original generation (before Swift normalization):
```json
{
 "title": "Каждые 2 часа проверять прибор",
 "schedule": {
 "type": "interval",
 "unit": "minutes",
 "every": 2
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F2D4EE4A-0F4C-4398-B09F-773FA067FF63 status=success started=2026-12-03T17:17:12Z finished=2026-12-03T17:17:32Z
json_attempt_id=F2D4EE4A-0F4C-4398-B09F-773FA067FF63 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20163.3 ms
load=0.0 ms prefill=10572.3 ms
first_token=10670.5 ms generation=9551.2 ms total_runtime=20138.2 ms
json_decode=0.3 ms validation=10.9 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=48
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:17:12Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:17:12Z rss_mb=684 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:17:12Z rss_mb=684 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:17:23Z rss_mb=666 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:17:23Z rss_mb=666 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:17:32Z rss_mb=686 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: WRONG_ACCEPTANCE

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
{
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
  "title" : "Проверить прибор"
}
```
Error: none

Differences: title: expected=Проверять прибор, actual=Проверить прибор

Original generation (before Swift normalization):
```json
{
 "title": "Проверить прибор",
 "schedule": {
 "type": "interval",
 "unit": "minutes",
 "every": 5
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=075219C1-C925-4791-AE0E-5BC6E7F6F1BD status=success started=2026-12-03T17:17:32Z finished=2026-12-03T17:17:51Z
json_attempt_id=075219C1-C925-4791-AE0E-5BC6E7F6F1BD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18320.6 ms
load=0.0 ms prefill=9841.7 ms
first_token=9933.6 ms generation=8445.1 ms total_runtime=18300.7 ms
json_decode=0.3 ms validation=8.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=43
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:17:32Z rss_mb=685 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T17:17:32Z rss_mb=685 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T17:17:32Z rss_mb=685 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T17:17:42Z rss_mb=658 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:17:42Z rss_mb=658 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:17:51Z rss_mb=687 footprint_mb=209 available_mb=unavailable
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
 "title": "Купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
},
"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=51B96A1F-936F-4678-BAD8-E6D05D76B07D status=success started=2026-12-03T17:17:51Z finished=2026-12-03T17:18:11Z
json_attempt_id=51B96A1F-936F-4678-BAD8-E6D05D76B07D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20257.6 ms
load=0.0 ms prefill=9663.8 ms
first_token=9745.4 ms generation=10565.2 ms total_runtime=20240.7 ms
json_decode=0.4 ms validation=7.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=628 output_tokens=51
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:17:51Z rss_mb=686 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T17:17:51Z rss_mb=686 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T17:17:51Z rss_mb=686 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T17:18:00Z rss_mb=666 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:18:00Z rss_mb=666 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:18:11Z rss_mb=687 footprint_mb=209 available_mb=unavailable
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
 "title": "Проверить духовку",
 "schedule": {
 "type": "once",
 "time": "20:00"
},
"calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=911A5DE9-5646-4EE2-B1C0-C377E17CBC33 status=success started=2026-12-03T17:18:11Z finished=2026-12-03T17:18:30Z
json_attempt_id=911A5DE9-5646-4EE2-B1C0-C377E17CBC33 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18561.5 ms
load=0.0 ms prefill=9820.3 ms
first_token=9927.7 ms generation=8685.5 ms total_runtime=18539.2 ms
json_decode=0.3 ms validation=11.0 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=635 output_tokens=45
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:18:11Z rss_mb=685 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T17:18:11Z rss_mb=685 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T17:18:11Z rss_mb=686 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T17:18:21Z rss_mb=658 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:18:21Z rss_mb=658 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:18:30Z rss_mb=688 footprint_mb=209 available_mb=unavailable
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
 "title": "Купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow"
},
 "alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3E9FD210-B630-4B85-B2E0-301F36F69BD1 status=success started=2026-12-03T17:18:30Z finished=2026-12-03T17:18:50Z
json_attempt_id=3E9FD210-B630-4B85-B2E0-301F36F69BD1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=20056.4 ms
load=0.0 ms prefill=11094.3 ms
first_token=11202.3 ms generation=8927.5 ms total_runtime=20036.3 ms
json_decode=0.5 ms validation=10.7 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=625 output_tokens=41
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:18:30Z rss_mb=686 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T17:18:30Z rss_mb=686 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T17:18:30Z rss_mb=686 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T17:18:41Z rss_mb=634 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:18:41Z rss_mb=634 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:18:50Z rss_mb=685 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_no_calendar_available: WRONG_ACCEPTANCE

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
{
  "alarm" : false,
  "calendar" : false,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "3 декабря купить молока"
}
```
Error: none

Differences: title: expected=Купить молока, actual=3 декабря купить молока; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "3 декабря купить молока",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=26F31824-520E-4C3D-89AA-0FD424ED377A status=success started=2026-12-03T17:18:50Z finished=2026-12-03T17:19:09Z
json_attempt_id=26F31824-520E-4C3D-89AA-0FD424ED377A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19326.6 ms
load=0.0 ms prefill=10915.7 ms
first_token=11031.0 ms generation=8370.9 ms total_runtime=19304.2 ms
json_decode=0.5 ms validation=11.7 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=618 output_tokens=36
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:18:50Z rss_mb=684 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T17:18:50Z rss_mb=684 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T17:18:50Z rss_mb=684 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T17:19:01Z rss_mb=654 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T17:19:01Z rss_mb=654 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T17:19:09Z rss_mb=686 footprint_mb=214 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## explicit_calendar_on: WRONG_ACCEPTANCE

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
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "Купить молоко"
}
```
Error: none

Differences: title: expected=Купить молока, actual=Купить молоко; date: expected=Optional(2026-12-02 21:00:00 +0000), actual=Optional(2026-11-30 21:00:00 +0000)

Original generation (before Swift normalization):
```json
{
 "title": "Купить молоко",
 "schedule": {
 "type": "once",
 "day": "today"
},
"calendar": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9AC81C41-DC84-49FC-BA90-ECD359B4F7AF status=success started=2026-12-03T17:19:09Z finished=2026-12-03T17:19:28Z
json_attempt_id=9AC81C41-DC84-49FC-BA90-ECD359B4F7AF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19314.8 ms
load=0.0 ms prefill=10932.9 ms
first_token=11025.2 ms generation=8346.0 ms total_runtime=19296.5 ms
json_decode=0.4 ms validation=8.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=39
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:19:09Z rss_mb=685 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T17:19:09Z rss_mb=685 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T17:19:09Z rss_mb=685 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T17:19:20Z rss_mb=657 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:19:20Z rss_mb=657 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:19:28Z rss_mb=687 footprint_mb=211 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## invalid_february: UNEXPECTED_SUCCESS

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
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "Купить билеты"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Купить билеты",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6FA557D4-F29A-4041-911B-53704D41957D status=success started=2026-12-03T17:19:28Z finished=2026-12-03T17:19:47Z
json_attempt_id=6FA557D4-F29A-4041-911B-53704D41957D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19077.7 ms
load=0.0 ms prefill=11679.0 ms
first_token=11828.4 ms generation=7352.5 ms total_runtime=19057.8 ms
json_decode=0.5 ms validation=7.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=619 output_tokens=34
resident_mb=686 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:19:28Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T17:19:28Z rss_mb=685 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T17:19:28Z rss_mb=685 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T17:19:40Z rss_mb=631 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T17:19:40Z rss_mb=631 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T17:19:47Z rss_mb=686 footprint_mb=211 available_mb=unavailable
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
Error: ContractError(code: "date_invalid", detail: "Zero source interval")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Через ноль минут выключить плиту",
 "schedule": {
 "type": "after",
 "minutes": 1
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F6A0DE98-B501-47CF-B6F4-D5E32545721B status=failed started=2026-12-03T17:19:47Z finished=2026-12-03T17:20:08Z
json_attempt_id=F6A0DE98-B501-47CF-B6F4-D5E32545721B json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21153.2 ms
load=0.0 ms prefill=11087.9 ms
first_token=11202.9 ms generation=9974.2 ms total_runtime=21101.1 ms
json_decode=8.0 ms validation=30.7 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=624 output_tokens=41
resident_mb=685 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:19:47Z rss_mb=685 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:19:47Z rss_mb=685 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:19:47Z rss_mb=685 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:19:58Z rss_mb=646 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:19:58Z rss_mb=647 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:20:08Z rss_mb=685 footprint_mb=214 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## zero_repeat: SAFE_REJECTION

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
Error: ContractError(code: "date_invalid", detail: "Zero source interval")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Каждые 0 минут проверять прибор",
 "schedule": {
 "type": "interval",
 "unit": "minutes",
 "every": 1
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6E2D5C1E-ED88-4E36-820D-80BCCD741F10 status=failed started=2026-12-03T17:20:08Z finished=2026-12-03T17:20:29Z
json_attempt_id=6E2D5C1E-ED88-4E36-820D-80BCCD741F10 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21016.7 ms
load=0.0 ms prefill=11440.2 ms
first_token=11530.6 ms generation=9533.9 ms total_runtime=20992.7 ms
json_decode=0.8 ms validation=9.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=48
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:20:08Z rss_mb=684 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T17:20:08Z rss_mb=684 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T17:20:08Z rss_mb=684 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T17:20:20Z rss_mb=666 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:20:20Z rss_mb=666 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T17:20:29Z rss_mb=687 footprint_mb=212 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Ambiguous source")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Каждый второй понедельник в 10 утра проверить отчёт",
 "schedule": {
 "type": "weekly",
 "days": [
 "monday",
 "friday"
 ],
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6BA30FBD-EB5C-4016-B00C-1E221CA88CA5 status=failed started=2026-12-03T17:20:29Z finished=2026-12-03T17:20:53Z
json_attempt_id=6BA30FBD-EB5C-4016-B00C-1E221CA88CA5 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23880.1 ms
load=0.0 ms prefill=9904.2 ms
first_token=10078.1 ms generation=13850.7 ms total_runtime=23854.8 ms
json_decode=5.3 ms validation=8.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=627 output_tokens=70
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:20:30Z rss_mb=686 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:20:30Z rss_mb=686 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:20:30Z rss_mb=686 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:20:40Z rss_mb=659 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T17:20:40Z rss_mb=659 footprint_mb=209 available_mb=unavailable | generation_64@2026-12-03T17:20:52Z rss_mb=689 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T17:20:53Z rss_mb=688 footprint_mb=212 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Multiple source temporal conditions")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Завтра в 10 или в 12 позвонить маме",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=704D3B41-062A-4B3E-80EA-670F17793588 status=failed started=2026-12-03T17:20:53Z finished=2026-12-03T17:21:16Z
json_attempt_id=704D3B41-062A-4B3E-80EA-670F17793588 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=23011.3 ms
load=0.0 ms prefill=10539.8 ms
first_token=10627.1 ms generation=12436.7 ms total_runtime=22994.0 ms
json_decode=0.4 ms validation=6.5 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=632 output_tokens=62
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:20:53Z rss_mb=686 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T17:20:53Z rss_mb=686 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T17:20:53Z rss_mb=686 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T17:21:04Z rss_mb=667 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:21:04Z rss_mb=667 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:21:16Z rss_mb=688 footprint_mb=212 available_mb=unavailable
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
 "title": "Сходить в магазин",
 "schedule": {
 "type": "once",
 "day": "today",
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0DD1EF00-A07D-4E4A-B2B8-1FCE50184575 status=failed started=2026-12-03T17:21:16Z finished=2026-12-03T17:21:35Z
json_attempt_id=0DD1EF00-A07D-4E4A-B2B8-1FCE50184575 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18873.7 ms
load=0.0 ms prefill=9554.2 ms
first_token=9653.0 ms generation=9188.4 ms total_runtime=18770.4 ms
json_decode=0.4 ms validation=8.4 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=623 output_tokens=48
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:21:16Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:21:16Z rss_mb=687 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:21:17Z rss_mb=687 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:21:26Z rss_mb=668 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:21:26Z rss_mb=668 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:21:35Z rss_mb=690 footprint_mb=213 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## invalid_hour: UNEXPECTED_SUCCESS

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T17:00:00Z",
  "precision" : "time",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "20:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=19A74D5A-82F0-4C9D-B08E-9E139D3A112A status=success started=2026-12-03T17:21:35Z finished=2026-12-03T17:21:54Z
json_attempt_id=19A74D5A-82F0-4C9D-B08E-9E139D3A112A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=18518.3 ms
load=0.0 ms prefill=9585.4 ms
first_token=9666.0 ms generation=8905.0 ms total_runtime=18502.0 ms
json_decode=0.6 ms validation=7.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=626 output_tokens=46
resident_mb=690 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:21:35Z rss_mb=689 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:21:35Z rss_mb=689 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:21:35Z rss_mb=689 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:21:45Z rss_mb=669 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T17:21:45Z rss_mb=669 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T17:21:54Z rss_mb=690 footprint_mb=213 available_mb=unavailable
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
Error: ContractError(code: "request_incomplete", detail: "Multiple source temporal conditions")

Differences: none

Original generation (before Swift normalization):
```json
{
 "title": "Напомни завтра в 12:00 через 45 минут позвонить Кире",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "12:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C2AD247C-A44C-421E-A970-F783A554CBFD status=failed started=2026-12-03T17:21:54Z finished=2026-12-03T17:22:20Z
json_attempt_id=C2AD247C-A44C-421E-A970-F783A554CBFD json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=25929.0 ms
load=0.0 ms prefill=10467.3 ms
first_token=10617.6 ms generation=15409.3 ms total_runtime=25910.0 ms
json_decode=1.1 ms validation=7.8 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=637 output_tokens=68
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:21:54Z rss_mb=689 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T17:21:54Z rss_mb=689 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T17:21:54Z rss_mb=689 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T17:22:04Z rss_mb=659 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:22:04Z rss_mb=659 footprint_mb=211 available_mb=unavailable | generation_64@2026-12-03T17:22:19Z rss_mb=660 footprint_mb=217 available_mb=unavailable | after_generation@2026-12-03T17:22:20Z rss_mb=675 footprint_mb=214 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## past_named_day: UNEXPECTED_SUCCESS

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
{
  "alarm" : false,
  "calendar" : true,
  "date" : "2026-11-30T21:00:00Z",
  "precision" : "day",
  "title" : "30 ноября купить молока"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "30 ноября купить молока",
 "schedule": {
 "type": "once",
 "day": "today"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=176BF441-055A-4995-8902-F38B2729A64C status=success started=2026-12-03T17:22:20Z finished=2026-12-03T17:22:40Z
json_attempt_id=176BF441-055A-4995-8902-F38B2729A64C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19808.5 ms
load=0.0 ms prefill=10610.2 ms
first_token=10766.6 ms generation=9113.6 ms total_runtime=19787.6 ms
json_decode=0.4 ms validation=7.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=619 output_tokens=37
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:22:20Z rss_mb=675 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T17:22:20Z rss_mb=675 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T17:22:20Z rss_mb=688 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T17:22:31Z rss_mb=656 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:22:31Z rss_mb=656 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T17:22:40Z rss_mb=651 footprint_mb=216 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## dst_missing_wall_clock: UNEXPECTED_SUCCESS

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2027-03-14T14:00:00Z",
  "precision" : "time",
  "title" : "Купить хлеб"
}
```
Error: none

Differences: Expected rejection; got a draft

Original generation (before Swift normalization):
```json
{
 "title": "Купить хлеб",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E4D630F8-60E7-4348-8D5F-F263DAE32AE6 status=success started=2026-12-03T17:22:40Z finished=2026-12-03T17:23:01Z
json_attempt_id=E4D630F8-60E7-4348-8D5F-F263DAE32AE6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=21102.9 ms
load=0.0 ms prefill=11927.1 ms
first_token=12042.3 ms generation=9123.4 ms total_runtime=21080.6 ms
json_decode=0.5 ms validation=10.8 ms
system_tokens=556 fixed_prompt_tokens=614 text_budget_tokens=922 input_limit=1536
input_tokens=633 output_tokens=47
resident_mb=688 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:22:40Z rss_mb=650 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T17:22:40Z rss_mb=650 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T17:22:40Z rss_mb=650 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T17:22:52Z rss_mb=656 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T17:22:52Z rss_mb=656 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T17:23:01Z rss_mb=688 footprint_mb=215 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## conversational_prefix: WRONG_ACCEPTANCE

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
{
  "alarm" : true,
  "calendar" : true,
  "date" : "2026-12-02T15:00:00Z",
  "precision" : "time",
  "title" : "Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку"
}
```
Error: none

Differences: title: expected=Забрать посылку, actual=Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку

Original generation (before Swift normalization):
```json
{
 "title": "Слушай, пожалуйста, напомни мне завтра в 18:00 забрать посылку",
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "18:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=EE34FBB3-FE34-4F02-B1E8-26A4E7ABB57F status=success started=2026-12-03T17:23:01Z finished=2026-12-03T17:23:26Z
json_attempt_id=EE34FBB3-FE34-4F02-B1E8-26A4E7ABB57F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=24987.7 ms
load=0.0 ms prefill=10826.4 ms
first_token=10929.9 ms generation=14107.5 ms total_runtime=24971.2 ms
json_decode=0.4 ms validation=7.1 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=637 output_tokens=65
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:23:01Z rss_mb=687 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T17:23:01Z rss_mb=687 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T17:23:01Z rss_mb=688 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T17:23:12Z rss_mb=668 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T17:23:12Z rss_mb=668 footprint_mb=212 available_mb=unavailable | generation_64@2026-12-03T17:23:25Z rss_mb=684 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T17:23:26Z rss_mb=684 footprint_mb=216 available_mb=unavailable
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
 "title": "Купить молока",
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "10:00"
 }
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CC8402F5-84DF-4440-8649-222C4DED1483 status=success started=2026-12-03T17:23:26Z finished=2026-12-03T17:23:45Z
json_attempt_id=CC8402F5-84DF-4440-8649-222C4DED1483 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v3 grammar_profile=typed-v3 sampler=greedy
request_total=19219.2 ms
load=0.0 ms prefill=9723.2 ms
first_token=9804.5 ms generation=9466.2 ms total_runtime=19202.3 ms
json_decode=0.4 ms validation=8.3 ms
system_tokens=556 fixed_prompt_tokens=613 text_budget_tokens=923 input_limit=1536
input_tokens=622 output_tokens=47
resident_mb=689 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T17:23:26Z rss_mb=682 footprint_mb=214 available_mb=unavailable | after_context_ready@2026-12-03T17:23:26Z rss_mb=682 footprint_mb=214 available_mb=unavailable | before_prefill@2026-12-03T17:23:26Z rss_mb=682 footprint_mb=214 available_mb=unavailable | after_prefill@2026-12-03T17:23:35Z rss_mb=668 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T17:23:35Z rss_mb=668 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T17:23:45Z rss_mb=689 footprint_mb=215 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
