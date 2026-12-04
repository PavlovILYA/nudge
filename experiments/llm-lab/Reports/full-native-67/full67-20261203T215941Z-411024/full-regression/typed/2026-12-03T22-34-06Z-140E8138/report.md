# LLM Lab 2026-12-03T22-34-06Z-140E8138

Contract: typed-v6. Fixed contexts; exact final draft comparison.

Correct: 56/67 (83.6%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 39 |
| SAFE_REJECTION | 17 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 11 |

Native measured attempts (including failures): 67/67. Runtime mean: 27795.3 ms; median: 18767.2 ms; p95 (nearest rank): 82943.4 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| ambiguous | 3 | 3 |
| calendar | 3 | 3 |
| clock | 2 | 2 |
| conversational | 1 | 1 |
| day_only | 1 | 1 |
| heldout_ambiguous_day | 1 | 1 |
| heldout_clock_rollover | 1 | 1 |
| heldout_conflicting_preferences | 1 | 1 |
| heldout_conflicting_schedule | 0 | 1 |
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
| invalid | 6 | 6 |
| midnight | 1 | 2 |
| preferences | 5 | 5 |
| relative | 3 | 3 |
| repeat | 6 | 6 |
| speech_spacing | 1 | 4 |
| timezone | 1 | 1 |
| undated | 0 | 3 |
| weekly | 6 | 8 |
| word_order | 2 | 3 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | RUNTIME_FAILURE |
| undated_call | RUNTIME_FAILURE |
| undated_clean | RUNTIME_FAILURE |
| tomorrow_milk_late_clock | PASS |
| tomorrow_bread_early_clock | RUNTIME_FAILURE |
| speech_spaced_noon | RUNTIME_FAILURE |
| speech_clean_noon | RUNTIME_FAILURE |
| speech_spaced_nine_thirty | RUNTIME_FAILURE |
| speech_spaced_fourteen | PASS |
| day_after_tomorrow | PASS |
| today_future | PASS |
| clock_evening_alarm | PASS |
| clock_morning_rollover | PASS |
| midnight_rollover | RUNTIME_FAILURE |
| midnight_tomorrow | PASS |
| december_day | PASS |
| december_exact | PASS |
| relative_45 | PASS |
| relative_ten_words | PASS |
| relative_hour | PASS |
| weekly_monday | RUNTIME_FAILURE |
| weekly_tuesday | PASS |
| weekly_wednesday | PASS |
| weekly_thursday | PASS |
| weekly_friday | PASS |
| weekly_saturday | PASS |
| weekly_sunday_noon | RUNTIME_FAILURE |
| weekly_multiple | PASS |
| daily_nine | PASS |
| every_three_days | PASS |
| every_two_weeks | PASS |
| monthly_fifth | PASS |
| every_two_hours | PASS |
| every_five_minutes | PASS |
| tomorrow_alarm_off | PASS |
| clock_calendar_off | PASS |
| day_alarm_off | PASS |
| day_no_calendar_available | PASS |
| explicit_calendar_on | PASS |
| invalid_february | SAFE_REJECTION |
| zero_relative | SAFE_REJECTION |
| zero_repeat | SAFE_REJECTION |
| unsupported_ordinal_weekday | SAFE_REJECTION |
| two_clock_ambiguity | SAFE_REJECTION |
| today_past_clock | SAFE_REJECTION |
| invalid_hour | SAFE_REJECTION |
| absolute_relative_conflict | SAFE_REJECTION |
| past_named_day | SAFE_REJECTION |
| dst_missing_wall_clock | SAFE_REJECTION |
| conversational_prefix | PASS |
| clock_middle_action | PASS |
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
| heldout_r06 | RUNTIME_FAILURE |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |

## undated_shop: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=603FBEEF-6D95-441D-B71D-05E1A91728D3 status=failed started=2026-12-03T22:34:07Z finished=2026-12-03T22:35:40Z
json_attempt_id=603FBEEF-6D95-441D-B71D-05E1A91728D3 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=93178.6 ms
load=21228.2 ms prefill=53069.2 ms
first_token=unavailable generation=unavailable total_runtime=91818.1 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=371 output_tokens=0
resident_mb=96 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:34:08Z rss_mb=9 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T22:34:41Z rss_mb=137 footprint_mb=103 available_mb=unavailable | after_context_ready@2026-12-03T22:34:43Z rss_mb=96 footprint_mb=150 available_mb=unavailable | before_prefill@2026-12-03T22:34:44Z rss_mb=150 footprint_mb=150 available_mb=unavailable | failed_native_operation@2026-12-03T22:35:37Z rss_mb=163 footprint_mb=188 available_mb=unavailable | after_unload@2026-12-03T22:35:40Z rss_mb=59 footprint_mb=55 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## undated_call: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9BCFBF2E-A572-474D-AF09-0B3E1EFB1D59 status=failed started=2026-12-03T22:35:42Z finished=2026-12-03T22:37:18Z
json_attempt_id=9BCFBF2E-A572-474D-AF09-0B3E1EFB1D59 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=96028.0 ms
load=30863.4 ms prefill=61737.2 ms
first_token=unavailable generation=unavailable total_runtime=95528.3 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=374 output_tokens=0
resident_mb=149 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:35:42Z rss_mb=8 footprint_mb=55 available_mb=unavailable | after_weights_load@2026-12-03T22:36:10Z rss_mb=301 footprint_mb=102 available_mb=unavailable | after_context_ready@2026-12-03T22:36:13Z rss_mb=149 footprint_mb=156 available_mb=unavailable | before_prefill@2026-12-03T22:36:14Z rss_mb=173 footprint_mb=156 available_mb=unavailable | failed_native_operation@2026-12-03T22:37:16Z rss_mb=322 footprint_mb=192 available_mb=unavailable | after_unload@2026-12-03T22:37:18Z rss_mb=60 footprint_mb=63 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## undated_clean: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "s
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B3D64376-F253-4D75-BB54-24B819BA671C status=failed started=2026-12-03T22:37:18Z finished=2026-12-03T22:38:41Z
json_attempt_id=B3D64376-F253-4D75-BB54-24B819BA671C json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=83154.1 ms
load=9872.7 ms prefill=18155.4 ms
first_token=28596.1 ms generation=50619.3 ms total_runtime=82943.4 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=370 output_tokens=4
resident_mb=589 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:37:18Z rss_mb=62 footprint_mb=63 available_mb=unavailable | after_weights_load@2026-12-03T22:37:28Z rss_mb=479 footprint_mb=106 available_mb=unavailable | after_context_ready@2026-12-03T22:37:28Z rss_mb=528 footprint_mb=152 available_mb=unavailable | before_prefill@2026-12-03T22:37:28Z rss_mb=539 footprint_mb=152 available_mb=unavailable | after_prefill@2026-12-03T22:37:46Z rss_mb=589 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T22:37:46Z rss_mb=589 footprint_mb=191 available_mb=unavailable | failed_native_operation@2026-12-03T22:38:37Z rss_mb=299 footprint_mb=196 available_mb=unavailable | after_unload@2026-12-03T22:38:41Z rss_mb=52 footprint_mb=49 available_mb=unavailable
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
{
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
attempt_id=57965D77-F027-48DE-BA4D-A899A224022D status=success started=2026-12-03T22:38:42Z finished=2026-12-03T22:39:22Z
json_attempt_id=57965D77-F027-48DE-BA4D-A899A224022D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=40204.8 ms
load=7246.1 ms prefill=13761.7 ms
first_token=21550.7 ms generation=17721.1 ms total_runtime=38922.1 ms
json_decode=70.5 ms validation=418.3 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=36
resident_mb=620 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:38:43Z rss_mb=19 footprint_mb=50 available_mb=unavailable | after_weights_load@2026-12-03T22:38:50Z rss_mb=509 footprint_mb=105 available_mb=unavailable | after_context_ready@2026-12-03T22:38:50Z rss_mb=565 footprint_mb=158 available_mb=unavailable | before_prefill@2026-12-03T22:38:50Z rss_mb=576 footprint_mb=158 available_mb=unavailable | after_prefill@2026-12-03T22:39:04Z rss_mb=593 footprint_mb=194 available_mb=unavailable | generation_0@2026-12-03T22:39:04Z rss_mb=593 footprint_mb=194 available_mb=unavailable | after_generation@2026-12-03T22:39:22Z rss_mb=620 footprint_mb=201 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_bread_early_clock: RUNTIME_FAILURE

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
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "10:00"
}

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3D7E079F-4432-4AE7-92EC-7A5E7848F0D8 status=failed started=2026-12-03T22:39:22Z finished=2026-12-03T22:40:29Z
json_attempt_id=3D7E079F-4432-4AE7-92EC-7A5E7848F0D8 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=66241.2 ms
load=0.0 ms prefill=23938.9 ms
first_token=26129.0 ms generation=36707.9 ms total_runtime=66034.4 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=378 output_tokens=35
resident_mb=593 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:39:22Z rss_mb=593 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T22:39:22Z rss_mb=593 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T22:39:23Z rss_mb=603 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T22:39:47Z rss_mb=532 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T22:39:47Z rss_mb=532 footprint_mb=199 available_mb=unavailable | failed_native_operation@2026-12-03T22:40:23Z rss_mb=580 footprint_mb=203 available_mb=unavailable | after_unload@2026-12-03T22:40:28Z rss_mb=24 footprint_mb=62 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8830BA8B-E9F7-41B3-A233-02BA816BF66D status=failed started=2026-12-03T22:40:29Z finished=2026-12-03T22:42:11Z
json_attempt_id=8830BA8B-E9F7-41B3-A233-02BA816BF66D json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=102663.6 ms
load=39268.2 ms prefill=57599.9 ms
first_token=unavailable generation=unavailable total_runtime=102154.4 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=385 output_tokens=0
resident_mb=221 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:40:29Z rss_mb=19 footprint_mb=62 available_mb=unavailable | after_weights_load@2026-12-03T22:41:07Z rss_mb=231 footprint_mb=111 available_mb=unavailable | after_context_ready@2026-12-03T22:41:09Z rss_mb=221 footprint_mb=167 available_mb=unavailable | before_prefill@2026-12-03T22:41:12Z rss_mb=172 footprint_mb=167 available_mb=unavailable | failed_native_operation@2026-12-03T22:42:10Z rss_mb=176 footprint_mb=203 available_mb=unavailable | after_unload@2026-12-03T22:42:11Z rss_mb=59 footprint_mb=69 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_clean_noon: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E6DC939B-E4D8-4780-AF86-465615D65754 status=failed started=2026-12-03T22:42:12Z finished=2026-12-03T22:43:37Z
json_attempt_id=E6DC939B-E4D8-4780-AF86-465615D65754 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=84983.0 ms
load=30524.0 ms prefill=42876.5 ms
first_token=unavailable generation=unavailable total_runtime=82935.3 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=385 output_tokens=0
resident_mb=57 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:42:14Z rss_mb=8 footprint_mb=68 available_mb=unavailable | after_weights_load@2026-12-03T22:42:42Z rss_mb=74 footprint_mb=121 available_mb=unavailable | after_context_ready@2026-12-03T22:42:45Z rss_mb=23 footprint_mb=174 available_mb=unavailable | before_prefill@2026-12-03T22:42:45Z rss_mb=74 footprint_mb=174 available_mb=unavailable | failed_native_operation@2026-12-03T22:43:29Z rss_mb=285 footprint_mb=210 available_mb=unavailable | after_unload@2026-12-03T22:43:37Z rss_mb=56 footprint_mb=76 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_nine_thirty: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=54BA3536-7961-443E-BF60-924950437AEC status=failed started=2026-12-03T22:43:38Z finished=2026-12-03T22:44:45Z
json_attempt_id=54BA3536-7961-443E-BF60-924950437AEC json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=66961.4 ms
load=33716.7 ms prefill=31228.7 ms
first_token=unavailable generation=unavailable total_runtime=66160.6 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=0
resident_mb=366 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=true recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:43:39Z rss_mb=39 footprint_mb=77 available_mb=unavailable | after_weights_load@2026-12-03T22:44:11Z rss_mb=351 footprint_mb=122 available_mb=unavailable | after_context_ready@2026-12-03T22:44:12Z rss_mb=366 footprint_mb=171 available_mb=unavailable | before_prefill@2026-12-03T22:44:13Z rss_mb=403 footprint_mb=172 available_mb=unavailable | failed_native_operation@2026-12-03T22:44:44Z rss_mb=343 footprint_mb=208 available_mb=unavailable | after_unload@2026-12-03T22:44:45Z rss_mb=61 footprint_mb=76 available_mb=unavailable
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
attempt_id=BEE82014-DD36-4D56-BA2F-634BBB690851 status=success started=2026-12-03T22:44:46Z finished=2026-12-03T22:45:18Z
json_attempt_id=BEE82014-DD36-4D56-BA2F-634BBB690851 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=31550.5 ms
load=9544.7 ms prefill=10616.4 ms
first_token=20710.5 ms generation=10441.6 ms total_runtime=30940.2 ms
json_decode=24.5 ms validation=166.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=36
resident_mb=623 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:44:47Z rss_mb=62 footprint_mb=77 available_mb=unavailable | after_weights_load@2026-12-03T22:44:56Z rss_mb=569 footprint_mb=121 available_mb=unavailable | after_context_ready@2026-12-03T22:44:56Z rss_mb=623 footprint_mb=170 available_mb=unavailable | before_prefill@2026-12-03T22:44:57Z rss_mb=631 footprint_mb=170 available_mb=unavailable | after_prefill@2026-12-03T22:45:07Z rss_mb=622 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T22:45:07Z rss_mb=622 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T22:45:18Z rss_mb=621 footprint_mb=203 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_after_tomorrow: PASS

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
  "date" : "2026-12-03T15:00:00Z",
  "precision" : "time",
  "title" : "Забрать посылку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "once",
"day": "day_after_tomorrow",
"time": "18:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=341ED919-0801-4044-A4F3-4E7F65C7E682 status=success started=2026-12-03T22:45:18Z finished=2026-12-03T22:45:45Z
json_attempt_id=341ED919-0801-4044-A4F3-4E7F65C7E682 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=26790.1 ms
load=0.0 ms prefill=15875.7 ms
first_token=16194.8 ms generation=10690.1 ms total_runtime=26698.8 ms
json_decode=3.0 ms validation=51.6 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=40
resident_mb=627 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:45:18Z rss_mb=624 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T22:45:18Z rss_mb=624 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T22:45:18Z rss_mb=635 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T22:45:34Z rss_mb=536 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T22:45:34Z rss_mb=536 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T22:45:45Z rss_mb=627 footprint_mb=204 available_mb=unavailable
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
attempt_id=B6529C9F-8237-41E8-8F05-C4ACC7DAE48A status=success started=2026-12-03T22:45:45Z finished=2026-12-03T22:46:06Z
json_attempt_id=B6529C9F-8237-41E8-8F05-C4ACC7DAE48A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=21477.9 ms
load=0.0 ms prefill=11084.1 ms
first_token=11867.3 ms generation=10165.0 ms total_runtime=21378.2 ms
json_decode=2.6 ms validation=50.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=35
resident_mb=629 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:45:45Z rss_mb=629 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T22:45:45Z rss_mb=629 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T22:45:45Z rss_mb=640 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T22:45:56Z rss_mb=593 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T22:45:56Z rss_mb=593 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T22:46:06Z rss_mb=621 footprint_mb=207 available_mb=unavailable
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
 "schedule": {
"type": "once",
"time": "20:00"
},"alarm": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D2034574-02F4-4DC4-950C-AD71D57AB186 status=success started=2026-12-03T22:46:06Z finished=2026-12-03T22:46:23Z
json_attempt_id=D2034574-02F4-4DC4-950C-AD71D57AB186 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16667.4 ms
load=0.0 ms prefill=8410.0 ms
first_token=8594.7 ms generation=7976.8 ms total_runtime=16519.1 ms
json_decode=5.0 ms validation=109.3 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=377 output_tokens=33
resident_mb=641 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:46:06Z rss_mb=622 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T22:46:06Z rss_mb=622 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T22:46:06Z rss_mb=633 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T22:46:15Z rss_mb=641 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T22:46:15Z rss_mb=641 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T22:46:23Z rss_mb=628 footprint_mb=208 available_mb=unavailable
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
 "schedule": {
"type": "once",
"time": "08:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=264BB352-DB60-47A7-9CA1-804858996072 status=success started=2026-12-03T22:46:23Z finished=2026-12-03T22:46:40Z
json_attempt_id=264BB352-DB60-47A7-9CA1-804858996072 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16914.3 ms
load=0.0 ms prefill=8930.6 ms
first_token=9078.9 ms generation=7824.7 ms total_runtime=16827.7 ms
json_decode=0.8 ms validation=50.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=377 output_tokens=29
resident_mb=635 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:46:23Z rss_mb=630 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T22:46:23Z rss_mb=630 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T22:46:23Z rss_mb=640 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T22:46:32Z rss_mb=635 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T22:46:32Z rss_mb=635 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T22:46:40Z rss_mb=626 footprint_mb=209 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## midnight_rollover: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C2B9A3BF-AB20-4ECB-A017-C2BA7BF28526 status=failed started=2026-12-03T22:46:40Z finished=2026-12-03T22:47:46Z
json_attempt_id=C2B9A3BF-AB20-4ECB-A017-C2BA7BF28526 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=66183.3 ms
load=0.0 ms prefill=64184.3 ms
first_token=unavailable generation=unavailable total_runtime=66143.7 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=0
resident_mb=626 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:46:40Z rss_mb=626 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T22:46:40Z rss_mb=626 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T22:46:40Z rss_mb=631 footprint_mb=209 available_mb=unavailable | failed_native_operation@2026-12-03T22:47:44Z rss_mb=330 footprint_mb=207 available_mb=unavailable | after_unload@2026-12-03T22:47:46Z rss_mb=60 footprint_mb=72 available_mb=unavailable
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
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "00:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=09597DF0-8E4D-4894-A737-42582C5EFF46 status=success started=2026-12-03T22:47:46Z finished=2026-12-03T22:48:16Z
json_attempt_id=09597DF0-8E4D-4894-A737-42582C5EFF46 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=29824.7 ms
load=9782.0 ms prefill=10877.3 ms
first_token=20944.6 ms generation=8779.7 ms total_runtime=29573.7 ms
json_decode=6.8 ms validation=67.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=36
resident_mb=658 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:47:46Z rss_mb=63 footprint_mb=72 available_mb=unavailable | after_weights_load@2026-12-03T22:47:55Z rss_mb=344 footprint_mb=121 available_mb=unavailable | after_context_ready@2026-12-03T22:47:56Z rss_mb=403 footprint_mb=174 available_mb=unavailable | before_prefill@2026-12-03T22:47:56Z rss_mb=414 footprint_mb=174 available_mb=unavailable | after_prefill@2026-12-03T22:48:07Z rss_mb=619 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T22:48:07Z rss_mb=619 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T22:48:16Z rss_mb=658 footprint_mb=215 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## december_day: PASS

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
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=07B8367B-135C-4A87-8739-F6BA345F24F8 status=success started=2026-12-03T22:48:16Z finished=2026-12-03T22:48:33Z
json_attempt_id=07B8367B-135C-4A87-8739-F6BA345F24F8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16411.9 ms
load=0.0 ms prefill=7821.1 ms
first_token=7958.5 ms generation=8419.3 ms total_runtime=16308.9 ms
json_decode=10.6 ms validation=65.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=371 output_tokens=34
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:48:16Z rss_mb=660 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T22:48:16Z rss_mb=660 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T22:48:16Z rss_mb=671 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T22:48:24Z rss_mb=661 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T22:48:24Z rss_mb=661 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T22:48:32Z rss_mb=671 footprint_mb=216 available_mb=unavailable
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
attempt_id=2B7417C6-622C-4757-88B4-6EC8A6F01DB9 status=success started=2026-12-03T22:48:33Z finished=2026-12-03T22:48:52Z
json_attempt_id=2B7417C6-622C-4757-88B4-6EC8A6F01DB9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19699.5 ms
load=0.0 ms prefill=7766.5 ms
first_token=8024.1 ms generation=11759.1 ms total_runtime=19576.4 ms
json_decode=1.4 ms validation=98.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=45
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:48:33Z rss_mb=672 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T22:48:33Z rss_mb=672 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T22:48:33Z rss_mb=672 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T22:48:40Z rss_mb=617 footprint_mb=214 available_mb=unavailable | generation_0@2026-12-03T22:48:40Z rss_mb=617 footprint_mb=214 available_mb=unavailable | after_generation@2026-12-03T22:48:52Z rss_mb=657 footprint_mb=217 available_mb=unavailable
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
 "schedule": {
"type": "after",
"minutes": 45
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6B47FC83-4D97-4BC1-AD8C-2557B5D1199A status=success started=2026-12-03T22:48:52Z finished=2026-12-03T22:49:08Z
json_attempt_id=6B47FC83-4D97-4BC1-AD8C-2557B5D1199A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=15673.4 ms
load=0.0 ms prefill=8139.3 ms
first_token=8369.4 ms generation=7261.6 ms total_runtime=15531.4 ms
json_decode=1.4 ms validation=101.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=25
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:48:52Z rss_mb=658 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T22:48:52Z rss_mb=658 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T22:48:52Z rss_mb=669 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T22:49:01Z rss_mb=644 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T22:49:01Z rss_mb=644 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T22:49:08Z rss_mb=664 footprint_mb=218 available_mb=unavailable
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
attempt_id=2603FBA7-4136-44B2-B25B-682682AE531A status=success started=2026-12-03T22:49:08Z finished=2026-12-03T22:49:22Z
json_attempt_id=2603FBA7-4136-44B2-B25B-682682AE531A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13547.4 ms
load=0.0 ms prefill=7431.4 ms
first_token=7636.5 ms generation=5927.4 ms total_runtime=13458.7 ms
json_decode=0.4 ms validation=63.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:49:08Z rss_mb=663 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T22:49:08Z rss_mb=663 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T22:49:08Z rss_mb=663 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T22:49:16Z rss_mb=632 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T22:49:16Z rss_mb=632 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T22:49:22Z rss_mb=671 footprint_mb=219 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_hour: PASS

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
  "title" : "Проверить почту"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "after",
"minutes": 60
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5E2DC6DD-27D3-45A4-861F-2897D8D97A38 status=success started=2026-12-03T22:49:22Z finished=2026-12-03T22:49:36Z
json_attempt_id=5E2DC6DD-27D3-45A4-861F-2897D8D97A38 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13988.3 ms
load=0.0 ms prefill=7821.0 ms
first_token=7971.1 ms generation=5999.1 ms total_runtime=13894.8 ms
json_decode=0.4 ms validation=57.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=372 output_tokens=25
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:49:22Z rss_mb=672 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T22:49:22Z rss_mb=672 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T22:49:22Z rss_mb=672 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T22:49:30Z rss_mb=636 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T22:49:30Z rss_mb=636 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T22:49:36Z rss_mb=671 footprint_mb=218 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_monday: RUNTIME_FAILURE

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
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "weekly",
"days": ["monday"],
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DC121D35-AF56-46EC-869D-658578FFF668 status=failed started=2026-12-03T22:49:36Z finished=2026-12-03T22:50:37Z
json_attempt_id=DC121D35-AF56-46EC-869D-658578FFF668 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=61564.9 ms
load=0.0 ms prefill=36440.3 ms
first_token=36836.2 ms generation=23710.8 ms total_runtime=61445.6 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=23
resident_mb=661 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:49:36Z rss_mb=661 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T22:49:36Z rss_mb=661 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T22:49:36Z rss_mb=672 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T22:50:12Z rss_mb=158 footprint_mb=217 available_mb=unavailable | generation_0@2026-12-03T22:50:12Z rss_mb=158 footprint_mb=217 available_mb=unavailable | failed_native_operation@2026-12-03T22:50:36Z rss_mb=619 footprint_mb=220 available_mb=unavailable | after_unload@2026-12-03T22:50:37Z rss_mb=71 footprint_mb=81 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["tuesday"],
"time": "14:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E8ED3ABA-B9A3-4E90-BCCF-ED9BC61F50D4 status=success started=2026-12-03T22:50:38Z finished=2026-12-03T22:50:59Z
json_attempt_id=E8ED3ABA-B9A3-4E90-BCCF-ED9BC61F50D4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=21551.1 ms
load=2782.1 ms prefill=8612.5 ms
first_token=11533.6 ms generation=9636.3 ms total_runtime=21072.8 ms
json_decode=17.6 ms validation=99.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=381 output_tokens=38
resident_mb=667 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:50:38Z rss_mb=71 footprint_mb=81 available_mb=unavailable | after_weights_load@2026-12-03T22:50:41Z rss_mb=614 footprint_mb=113 available_mb=unavailable | after_context_ready@2026-12-03T22:50:41Z rss_mb=667 footprint_mb=160 available_mb=unavailable | before_prefill@2026-12-03T22:50:41Z rss_mb=669 footprint_mb=160 available_mb=unavailable | after_prefill@2026-12-03T22:50:50Z rss_mb=653 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T22:50:50Z rss_mb=653 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T22:50:59Z rss_mb=665 footprint_mb=219 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["wednesday"],
"time": "20:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AC7FC2A0-E3A7-4B4B-81B1-74F2B062A1AD status=success started=2026-12-03T22:50:59Z finished=2026-12-03T22:51:17Z
json_attempt_id=AC7FC2A0-E3A7-4B4B-81B1-74F2B062A1AD json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=17982.8 ms
load=0.0 ms prefill=8774.3 ms
first_token=8924.3 ms generation=9061.5 ms total_runtime=17875.9 ms
json_decode=0.5 ms validation=56.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=38
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:51:00Z rss_mb=667 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T22:51:00Z rss_mb=667 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T22:51:00Z rss_mb=672 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T22:51:08Z rss_mb=633 footprint_mb=217 available_mb=unavailable | generation_0@2026-12-03T22:51:08Z rss_mb=633 footprint_mb=217 available_mb=unavailable | after_generation@2026-12-03T22:51:17Z rss_mb=671 footprint_mb=220 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["thursday"],
"time": "18:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=25AF6FD3-D494-4D94-A5E4-04EFF050D21C status=success started=2026-12-03T22:51:17Z finished=2026-12-03T22:51:41Z
json_attempt_id=25AF6FD3-D494-4D94-A5E4-04EFF050D21C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=23038.6 ms
load=0.0 ms prefill=8102.8 ms
first_token=8251.4 ms generation=13362.8 ms total_runtime=21604.3 ms
json_decode=929.5 ms validation=460.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=381 output_tokens=38
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:51:18Z rss_mb=672 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T22:51:18Z rss_mb=672 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T22:51:18Z rss_mb=673 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T22:51:26Z rss_mb=625 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T22:51:26Z rss_mb=625 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T22:51:39Z rss_mb=593 footprint_mb=221 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["friday"],
"time": "20:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8F0B7AB8-5538-4780-8B16-BDC0FFCCA2A3 status=success started=2026-12-03T22:51:41Z finished=2026-12-03T22:52:02Z
json_attempt_id=8F0B7AB8-5538-4780-8B16-BDC0FFCCA2A3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=21073.3 ms
load=0.0 ms prefill=11537.8 ms
first_token=12016.2 ms generation=8664.3 ms total_runtime=20505.4 ms
json_decode=0.7 ms validation=159.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=37
resident_mb=659 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:51:42Z rss_mb=520 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T22:51:42Z rss_mb=520 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T22:51:42Z rss_mb=534 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T22:51:53Z rss_mb=611 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T22:51:53Z rss_mb=611 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T22:52:02Z rss_mb=659 footprint_mb=222 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["saturday"],
"time": "09:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3913224F-9F6B-45DF-A7C6-BEE1A9B23820 status=success started=2026-12-03T22:52:02Z finished=2026-12-03T22:52:23Z
json_attempt_id=3913224F-9F6B-45DF-A7C6-BEE1A9B23820 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=21139.8 ms
load=0.0 ms prefill=9295.6 ms
first_token=9551.5 ms generation=11500.6 ms total_runtime=20966.9 ms
json_decode=3.3 ms validation=123.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=38
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:52:02Z rss_mb=661 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T22:52:02Z rss_mb=661 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T22:52:02Z rss_mb=672 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T22:52:12Z rss_mb=640 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T22:52:12Z rss_mb=640 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T22:52:23Z rss_mb=636 footprint_mb=223 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: RUNTIME_FAILURE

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
null
```
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "weekly",

```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3C40869F-33FD-4DBA-BB9C-C02BC1A7EDB7 status=failed started=2026-12-03T22:52:23Z finished=2026-12-03T22:53:40Z
json_attempt_id=3C40869F-33FD-4DBA-BB9C-C02BC1A7EDB7 json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=77048.6 ms
load=0.0 ms prefill=8461.1 ms
first_token=8663.0 ms generation=64800.0 ms total_runtime=76943.2 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=15
resident_mb=650 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T22:52:23Z rss_mb=638 footprint_mb=224 available_mb=unavailable | after_context_ready@2026-12-03T22:52:23Z rss_mb=638 footprint_mb=224 available_mb=unavailable | before_prefill@2026-12-03T22:52:24Z rss_mb=649 footprint_mb=224 available_mb=unavailable | after_prefill@2026-12-03T22:52:32Z rss_mb=650 footprint_mb=221 available_mb=unavailable | generation_0@2026-12-03T22:52:32Z rss_mb=650 footprint_mb=221 available_mb=unavailable | failed_native_operation@2026-12-03T22:53:37Z rss_mb=366 footprint_mb=224 available_mb=unavailable | after_unload@2026-12-03T22:53:40Z rss_mb=50 footprint_mb=86 available_mb=unavailable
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
 "schedule": {
"type": "weekly",
"days": ["monday","friday"],
"time": "09:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=77A988BD-4333-478A-B25D-0F762A2BEE81 status=success started=2026-12-03T22:53:41Z finished=2026-12-03T22:54:09Z
json_attempt_id=77A988BD-4333-478A-B25D-0F762A2BEE81 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=28128.1 ms
load=7654.5 ms prefill=9629.5 ms
first_token=17718.7 ms generation=10215.7 ms total_runtime=27779.1 ms
json_decode=5.2 ms validation=115.3 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=41
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T22:53:41Z rss_mb=29 footprint_mb=86 available_mb=unavailable | after_weights_load@2026-12-03T22:53:48Z rss_mb=559 footprint_mb=131 available_mb=unavailable | after_context_ready@2026-12-03T22:53:49Z rss_mb=608 footprint_mb=186 available_mb=unavailable | before_prefill@2026-12-03T22:53:49Z rss_mb=604 footprint_mb=186 available_mb=unavailable | after_prefill@2026-12-03T22:53:59Z rss_mb=629 footprint_mb=223 available_mb=unavailable | generation_0@2026-12-03T22:53:59Z rss_mb=629 footprint_mb=223 available_mb=unavailable | after_generation@2026-12-03T22:54:09Z rss_mb=671 footprint_mb=227 available_mb=unavailable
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
attempt_id=5EE36438-FD2B-4050-88E9-7C1ACA7A24E2 status=success started=2026-12-03T22:54:09Z finished=2026-12-03T22:54:29Z
json_attempt_id=5EE36438-FD2B-4050-88E9-7C1ACA7A24E2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19765.5 ms
load=0.0 ms prefill=8771.4 ms
first_token=8904.5 ms generation=10525.5 ms total_runtime=19334.7 ms
json_decode=45.6 ms validation=330.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=378 output_tokens=43
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:54:09Z rss_mb=673 footprint_mb=227 available_mb=unavailable | after_context_ready@2026-12-03T22:54:09Z rss_mb=673 footprint_mb=227 available_mb=unavailable | before_prefill@2026-12-03T22:54:09Z rss_mb=674 footprint_mb=227 available_mb=unavailable | after_prefill@2026-12-03T22:54:18Z rss_mb=631 footprint_mb=225 available_mb=unavailable | generation_0@2026-12-03T22:54:18Z rss_mb=631 footprint_mb=225 available_mb=unavailable | after_generation@2026-12-03T22:54:29Z rss_mb=655 footprint_mb=228 available_mb=unavailable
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
attempt_id=745A92ED-93AB-45C9-BD14-356B018D1B16 status=success started=2026-12-03T22:54:32Z finished=2026-12-03T22:54:52Z
json_attempt_id=745A92ED-93AB-45C9-BD14-356B018D1B16 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=20514.5 ms
load=0.0 ms prefill=8372.2 ms
first_token=8636.9 ms generation=11920.1 ms total_runtime=20394.7 ms
json_decode=1.1 ms validation=67.3 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=383 output_tokens=43
resident_mb=657 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:54:32Z rss_mb=657 footprint_mb=228 available_mb=unavailable | after_context_ready@2026-12-03T22:54:32Z rss_mb=657 footprint_mb=228 available_mb=unavailable | before_prefill@2026-12-03T22:54:32Z rss_mb=668 footprint_mb=228 available_mb=unavailable | after_prefill@2026-12-03T22:54:40Z rss_mb=632 footprint_mb=226 available_mb=unavailable | generation_0@2026-12-03T22:54:40Z rss_mb=632 footprint_mb=226 available_mb=unavailable | after_generation@2026-12-03T22:54:52Z rss_mb=656 footprint_mb=229 available_mb=unavailable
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
 "schedule": {
"type": "interval",
"unit": "weeks",
"every": 2,
"time": "15:00"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7642A8E9-CE8F-436A-BB32-D1708C849E56 status=success started=2026-12-03T22:54:52Z finished=2026-12-03T22:55:13Z
json_attempt_id=7642A8E9-CE8F-436A-BB32-D1708C849E56 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=20749.4 ms
load=0.0 ms prefill=9002.3 ms
first_token=9181.8 ms generation=11553.4 ms total_runtime=20639.9 ms
json_decode=1.1 ms validation=82.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=383 output_tokens=43
resident_mb=658 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:54:52Z rss_mb=658 footprint_mb=229 available_mb=unavailable | after_context_ready@2026-12-03T22:54:52Z rss_mb=658 footprint_mb=229 available_mb=unavailable | before_prefill@2026-12-03T22:54:52Z rss_mb=669 footprint_mb=229 available_mb=unavailable | after_prefill@2026-12-03T22:55:01Z rss_mb=628 footprint_mb=226 available_mb=unavailable | generation_0@2026-12-03T22:55:01Z rss_mb=628 footprint_mb=226 available_mb=unavailable | after_generation@2026-12-03T22:55:13Z rss_mb=633 footprint_mb=229 available_mb=unavailable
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
attempt_id=6BB813BF-B8B2-406F-B14F-AC97E24E9070 status=success started=2026-12-03T22:55:13Z finished=2026-12-03T22:55:30Z
json_attempt_id=6BB813BF-B8B2-406F-B14F-AC97E24E9070 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16569.4 ms
load=0.0 ms prefill=8596.7 ms
first_token=8820.2 ms generation=7586.6 ms total_runtime=16269.6 ms
json_decode=0.4 ms validation=244.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=31
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:55:13Z rss_mb=635 footprint_mb=229 available_mb=unavailable | after_context_ready@2026-12-03T22:55:13Z rss_mb=635 footprint_mb=229 available_mb=unavailable | before_prefill@2026-12-03T22:55:13Z rss_mb=646 footprint_mb=229 available_mb=unavailable | after_prefill@2026-12-03T22:55:22Z rss_mb=637 footprint_mb=227 available_mb=unavailable | generation_0@2026-12-03T22:55:22Z rss_mb=637 footprint_mb=227 available_mb=unavailable | after_generation@2026-12-03T22:55:29Z rss_mb=673 footprint_mb=230 available_mb=unavailable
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
attempt_id=92B20ED4-F5AB-4E1B-A41F-7261D3973D35 status=success started=2026-12-03T22:55:33Z finished=2026-12-03T22:55:52Z
json_attempt_id=92B20ED4-F5AB-4E1B-A41F-7261D3973D35 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19177.3 ms
load=0.0 ms prefill=9469.8 ms
first_token=9769.2 ms generation=9523.2 ms total_runtime=19048.8 ms
json_decode=11.2 ms validation=73.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=31
resident_mb=658 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:55:33Z rss_mb=643 footprint_mb=230 available_mb=unavailable | after_context_ready@2026-12-03T22:55:33Z rss_mb=643 footprint_mb=230 available_mb=unavailable | before_prefill@2026-12-03T22:55:33Z rss_mb=643 footprint_mb=230 available_mb=unavailable | after_prefill@2026-12-03T22:55:43Z rss_mb=627 footprint_mb=227 available_mb=unavailable | generation_0@2026-12-03T22:55:43Z rss_mb=627 footprint_mb=227 available_mb=unavailable | after_generation@2026-12-03T22:55:52Z rss_mb=658 footprint_mb=230 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## every_five_minutes: PASS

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
"unit": "minutes",
"every": 5
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=45EC42DC-ABC4-4C4F-8268-49ED7AAB44CA status=success started=2026-12-03T22:55:52Z finished=2026-12-03T22:56:10Z
json_attempt_id=45EC42DC-ABC4-4C4F-8268-49ED7AAB44CA json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=17328.9 ms
load=0.0 ms prefill=8783.4 ms
first_token=9005.8 ms generation=8314.5 ms total_runtime=17223.8 ms
json_decode=0.4 ms validation=67.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=31
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:55:52Z rss_mb=660 footprint_mb=230 available_mb=unavailable | after_context_ready@2026-12-03T22:55:52Z rss_mb=660 footprint_mb=230 available_mb=unavailable | before_prefill@2026-12-03T22:55:52Z rss_mb=671 footprint_mb=230 available_mb=unavailable | after_prefill@2026-12-03T22:56:01Z rss_mb=642 footprint_mb=227 available_mb=unavailable | generation_0@2026-12-03T22:56:01Z rss_mb=642 footprint_mb=227 available_mb=unavailable | after_generation@2026-12-03T22:56:09Z rss_mb=671 footprint_mb=231 available_mb=unavailable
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
 "schedule": {
"type": "once",
"day": "tomorrow",
"time": "10:00"
},"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=76E270DE-E195-47DD-9F1A-9C88AD9F0A91 status=success started=2026-12-03T22:56:10Z finished=2026-12-03T22:56:32Z
json_attempt_id=76E270DE-E195-47DD-9F1A-9C88AD9F0A91 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=21806.0 ms
load=0.0 ms prefill=11819.3 ms
first_token=11963.8 ms generation=9806.5 ms total_runtime=21682.2 ms
json_decode=3.9 ms validation=84.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=381 output_tokens=40
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:56:10Z rss_mb=672 footprint_mb=230 available_mb=unavailable | after_context_ready@2026-12-03T22:56:10Z rss_mb=672 footprint_mb=230 available_mb=unavailable | before_prefill@2026-12-03T22:56:10Z rss_mb=672 footprint_mb=230 available_mb=unavailable | after_prefill@2026-12-03T22:56:22Z rss_mb=635 footprint_mb=228 available_mb=unavailable | generation_0@2026-12-03T22:56:22Z rss_mb=635 footprint_mb=228 available_mb=unavailable | after_generation@2026-12-03T22:56:31Z rss_mb=660 footprint_mb=231 available_mb=unavailable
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
 "schedule": {
"type": "once",
"time": "20:00"
},"calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C234E21A-EB08-455F-9FEB-1DB49AC3CFDB status=success started=2026-12-03T22:56:32Z finished=2026-12-03T22:56:51Z
json_attempt_id=C234E21A-EB08-455F-9FEB-1DB49AC3CFDB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19291.7 ms
load=0.0 ms prefill=9546.3 ms
first_token=9788.8 ms generation=9460.5 ms total_runtime=19157.4 ms
json_decode=1.9 ms validation=92.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=388 output_tokens=33
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:56:32Z rss_mb=661 footprint_mb=231 available_mb=unavailable | after_context_ready@2026-12-03T22:56:32Z rss_mb=661 footprint_mb=231 available_mb=unavailable | before_prefill@2026-12-03T22:56:32Z rss_mb=672 footprint_mb=231 available_mb=unavailable | after_prefill@2026-12-03T22:56:41Z rss_mb=601 footprint_mb=228 available_mb=unavailable | generation_0@2026-12-03T22:56:41Z rss_mb=601 footprint_mb=228 available_mb=unavailable | after_generation@2026-12-03T22:56:51Z rss_mb=656 footprint_mb=231 available_mb=unavailable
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
 "schedule": {
"type": "once",
"day": "tomorrow"
},"alarm": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C89D19BB-0E72-4E6C-8300-7CC0349DDF18 status=success started=2026-12-03T22:56:51Z finished=2026-12-03T22:57:09Z
json_attempt_id=C89D19BB-0E72-4E6C-8300-7CC0349DDF18 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=18470.4 ms
load=0.0 ms prefill=10058.4 ms
first_token=10349.9 ms generation=8243.5 ms total_runtime=18385.8 ms
json_decode=0.8 ms validation=57.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=378 output_tokens=30
resident_mb=658 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:56:51Z rss_mb=658 footprint_mb=231 available_mb=unavailable | after_context_ready@2026-12-03T22:56:51Z rss_mb=658 footprint_mb=231 available_mb=unavailable | before_prefill@2026-12-03T22:56:51Z rss_mb=669 footprint_mb=231 available_mb=unavailable | after_prefill@2026-12-03T22:57:01Z rss_mb=595 footprint_mb=229 available_mb=unavailable | generation_0@2026-12-03T22:57:01Z rss_mb=595 footprint_mb=229 available_mb=unavailable | after_generation@2026-12-03T22:57:09Z rss_mb=658 footprint_mb=232 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## day_no_calendar_available: PASS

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
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0F5453DF-AA6B-451F-B510-999464BE930E status=success started=2026-12-03T22:57:09Z finished=2026-12-03T22:57:27Z
json_attempt_id=0F5453DF-AA6B-451F-B510-999464BE930E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=17446.8 ms
load=0.0 ms prefill=8231.9 ms
first_token=8495.9 ms generation=8907.9 ms total_runtime=17344.9 ms
json_decode=10.2 ms validation=61.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=371 output_tokens=34
resident_mb=659 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:57:09Z rss_mb=659 footprint_mb=232 available_mb=unavailable | after_context_ready@2026-12-03T22:57:09Z rss_mb=659 footprint_mb=232 available_mb=unavailable | before_prefill@2026-12-03T22:57:10Z rss_mb=670 footprint_mb=232 available_mb=unavailable | after_prefill@2026-12-03T22:57:18Z rss_mb=635 footprint_mb=229 available_mb=unavailable | generation_0@2026-12-03T22:57:18Z rss_mb=635 footprint_mb=229 available_mb=unavailable | after_generation@2026-12-03T22:57:27Z rss_mb=657 footprint_mb=232 available_mb=unavailable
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
attempt_id=0046014C-8EDD-46A7-85CE-E468D69DD324 status=success started=2026-12-03T22:57:27Z finished=2026-12-03T22:57:45Z
json_attempt_id=0046014C-8EDD-46A7-85CE-E468D69DD324 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=18208.0 ms
load=0.0 ms prefill=8262.9 ms
first_token=8487.5 ms generation=9694.9 ms total_runtime=18121.0 ms
json_decode=2.8 ms validation=57.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=38
resident_mb=662 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:57:27Z rss_mb=659 footprint_mb=232 available_mb=unavailable | after_context_ready@2026-12-03T22:57:27Z rss_mb=659 footprint_mb=232 available_mb=unavailable | before_prefill@2026-12-03T22:57:27Z rss_mb=643 footprint_mb=232 available_mb=unavailable | after_prefill@2026-12-03T22:57:35Z rss_mb=633 footprint_mb=230 available_mb=unavailable | generation_0@2026-12-03T22:57:35Z rss_mb=633 footprint_mb=230 available_mb=unavailable | after_generation@2026-12-03T22:57:45Z rss_mb=662 footprint_mb=233 available_mb=unavailable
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
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F6CB74B8-29C1-4CF8-BF63-A36704058DE2 status=failed started=2026-12-03T22:57:45Z finished=2026-12-03T22:58:00Z
json_attempt_id=F6CB74B8-29C1-4CF8-BF63-A36704058DE2 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=14504.5 ms
load=0.0 ms prefill=8451.1 ms
first_token=8722.7 ms generation=5899.6 ms total_runtime=14444.3 ms
json_decode=13.8 ms validation=9.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=372 output_tokens=25
resident_mb=649 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:57:45Z rss_mb=647 footprint_mb=232 available_mb=unavailable | after_context_ready@2026-12-03T22:57:45Z rss_mb=647 footprint_mb=232 available_mb=unavailable | before_prefill@2026-12-03T22:57:45Z rss_mb=647 footprint_mb=232 available_mb=unavailable | after_prefill@2026-12-03T22:57:54Z rss_mb=622 footprint_mb=230 available_mb=unavailable | generation_0@2026-12-03T22:57:54Z rss_mb=622 footprint_mb=230 available_mb=unavailable | after_generation@2026-12-03T22:58:00Z rss_mb=649 footprint_mb=233 available_mb=unavailable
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
attempt_id=837863B4-6D89-4EAF-9E37-8B157B03E938 status=failed started=2026-12-03T22:58:00Z finished=2026-12-03T22:58:10Z
json_attempt_id=837863B4-6D89-4EAF-9E37-8B157B03E938 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=10684.3 ms
load=0.0 ms prefill=8076.4 ms
first_token=8247.4 ms generation=2478.2 ms total_runtime=10634.2 ms
json_decode=0.3 ms validation=18.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=377 output_tokens=11
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:58:00Z rss_mb=650 footprint_mb=233 available_mb=unavailable | after_context_ready@2026-12-03T22:58:00Z rss_mb=650 footprint_mb=233 available_mb=unavailable | before_prefill@2026-12-03T22:58:00Z rss_mb=661 footprint_mb=233 available_mb=unavailable | after_prefill@2026-12-03T22:58:08Z rss_mb=643 footprint_mb=230 available_mb=unavailable | generation_0@2026-12-03T22:58:08Z rss_mb=643 footprint_mb=230 available_mb=unavailable | after_generation@2026-12-03T22:58:10Z rss_mb=671 footprint_mb=232 available_mb=unavailable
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
Error: ContractError(code: "date_invalid", detail: "Invalid recurrence")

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
attempt_id=B678577D-9EAC-4EC5-A4DA-BCA0896D19FD status=failed started=2026-12-03T22:58:10Z finished=2026-12-03T22:58:24Z
json_attempt_id=B678577D-9EAC-4EC5-A4DA-BCA0896D19FD json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13876.3 ms
load=0.0 ms prefill=7731.8 ms
first_token=7825.4 ms generation=6042.0 ms total_runtime=13815.9 ms
json_decode=2.4 ms validation=20.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=25
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:58:10Z rss_mb=672 footprint_mb=232 available_mb=unavailable | after_context_ready@2026-12-03T22:58:10Z rss_mb=672 footprint_mb=232 available_mb=unavailable | before_prefill@2026-12-03T22:58:10Z rss_mb=672 footprint_mb=232 available_mb=unavailable | after_prefill@2026-12-03T22:58:18Z rss_mb=662 footprint_mb=231 available_mb=unavailable | generation_0@2026-12-03T22:58:18Z rss_mb=662 footprint_mb=231 available_mb=unavailable | after_generation@2026-12-03T22:58:24Z rss_mb=659 footprint_mb=234 available_mb=unavailable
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
Error: ContractError(code: "recurrence_unsupported", detail: "Ordinal weekday recurrence")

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
attempt_id=3666B2CF-3768-45EA-BA17-C3A09C7139E7 status=failed started=2026-12-03T22:58:24Z finished=2026-12-03T22:58:37Z
json_attempt_id=3666B2CF-3768-45EA-BA17-C3A09C7139E7 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13229.3 ms
load=0.0 ms prefill=7771.2 ms
first_token=7904.1 ms generation=5337.2 ms total_runtime=13187.1 ms
json_decode=0.3 ms validation=10.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=26
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:58:24Z rss_mb=660 footprint_mb=234 available_mb=unavailable | after_context_ready@2026-12-03T22:58:24Z rss_mb=660 footprint_mb=234 available_mb=unavailable | before_prefill@2026-12-03T22:58:24Z rss_mb=671 footprint_mb=234 available_mb=unavailable | after_prefill@2026-12-03T22:58:32Z rss_mb=658 footprint_mb=231 available_mb=unavailable | generation_0@2026-12-03T22:58:32Z rss_mb=658 footprint_mb=231 available_mb=unavailable | after_generation@2026-12-03T22:58:37Z rss_mb=670 footprint_mb=234 available_mb=unavailable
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
attempt_id=088B93F5-062C-42AE-ACE5-DD0D71233BC3 status=failed started=2026-12-03T22:58:38Z finished=2026-12-03T22:58:52Z
json_attempt_id=088B93F5-062C-42AE-ACE5-DD0D71233BC3 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=14081.2 ms
load=0.0 ms prefill=7491.8 ms
first_token=7597.6 ms generation=6514.7 ms total_runtime=14045.3 ms
json_decode=0.3 ms validation=16.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=385 output_tokens=25
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:58:38Z rss_mb=670 footprint_mb=234 available_mb=unavailable | after_context_ready@2026-12-03T22:58:38Z rss_mb=670 footprint_mb=234 available_mb=unavailable | before_prefill@2026-12-03T22:58:38Z rss_mb=670 footprint_mb=234 available_mb=unavailable | after_prefill@2026-12-03T22:58:46Z rss_mb=662 footprint_mb=230 available_mb=unavailable | generation_0@2026-12-03T22:58:46Z rss_mb=662 footprint_mb=230 available_mb=unavailable | after_generation@2026-12-03T22:58:52Z rss_mb=672 footprint_mb=233 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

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
attempt_id=8BF9A9B9-38F0-4FFA-BA52-01DB3AF08F5E status=failed started=2026-12-03T22:58:52Z finished=2026-12-03T22:59:05Z
json_attempt_id=8BF9A9B9-38F0-4FFA-BA52-01DB3AF08F5E json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12575.9 ms
load=0.0 ms prefill=7724.9 ms
first_token=7848.1 ms generation=4788.5 ms total_runtime=12542.0 ms
json_decode=0.2 ms validation=6.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=25
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:58:52Z rss_mb=673 footprint_mb=233 available_mb=unavailable | after_context_ready@2026-12-03T22:58:52Z rss_mb=673 footprint_mb=233 available_mb=unavailable | before_prefill@2026-12-03T22:58:52Z rss_mb=673 footprint_mb=233 available_mb=unavailable | after_prefill@2026-12-03T22:59:00Z rss_mb=645 footprint_mb=231 available_mb=unavailable | generation_0@2026-12-03T22:59:00Z rss_mb=645 footprint_mb=231 available_mb=unavailable | after_generation@2026-12-03T22:59:05Z rss_mb=672 footprint_mb=234 available_mb=unavailable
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
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CD4DB4B3-0582-46F0-84B8-9D7C78433347 status=failed started=2026-12-03T22:59:05Z finished=2026-12-03T22:59:17Z
json_attempt_id=CD4DB4B3-0582-46F0-84B8-9D7C78433347 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=11771.7 ms
load=0.0 ms prefill=7092.8 ms
first_token=7167.5 ms generation=4617.0 ms total_runtime=11736.7 ms
json_decode=0.6 ms validation=8.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:59:05Z rss_mb=672 footprint_mb=234 available_mb=unavailable | after_context_ready@2026-12-03T22:59:05Z rss_mb=672 footprint_mb=234 available_mb=unavailable | before_prefill@2026-12-03T22:59:05Z rss_mb=672 footprint_mb=234 available_mb=unavailable | after_prefill@2026-12-03T22:59:12Z rss_mb=612 footprint_mb=231 available_mb=unavailable | generation_0@2026-12-03T22:59:12Z rss_mb=612 footprint_mb=231 available_mb=unavailable | after_generation@2026-12-03T22:59:17Z rss_mb=661 footprint_mb=234 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Competing source conditions")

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
attempt_id=6DF3947B-CEF8-406D-9B5E-2B158F272998 status=failed started=2026-12-03T22:59:17Z finished=2026-12-03T22:59:30Z
json_attempt_id=6DF3947B-CEF8-406D-9B5E-2B158F272998 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13240.6 ms
load=0.0 ms prefill=8079.7 ms
first_token=8229.3 ms generation=5069.5 ms total_runtime=13210.3 ms
json_decode=0.2 ms validation=14.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=390 output_tokens=26
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:59:17Z rss_mb=662 footprint_mb=234 available_mb=unavailable | after_context_ready@2026-12-03T22:59:17Z rss_mb=662 footprint_mb=234 available_mb=unavailable | before_prefill@2026-12-03T22:59:17Z rss_mb=673 footprint_mb=234 available_mb=unavailable | after_prefill@2026-12-03T22:59:25Z rss_mb=629 footprint_mb=232 available_mb=unavailable | generation_0@2026-12-03T22:59:25Z rss_mb=629 footprint_mb=232 available_mb=unavailable | after_generation@2026-12-03T22:59:30Z rss_mb=673 footprint_mb=235 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## past_named_day: SAFE_REJECTION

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
Error: ContractError(code: "date_past", detail: "Past source date")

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
attempt_id=919039AD-2EE0-445A-97B9-8BAA9082FAE1 status=failed started=2026-12-03T22:59:30Z finished=2026-12-03T22:59:43Z
json_attempt_id=919039AD-2EE0-445A-97B9-8BAA9082FAE1 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12758.9 ms
load=0.0 ms prefill=7447.2 ms
first_token=7553.4 ms generation=5248.2 ms total_runtime=12733.8 ms
json_decode=0.8 ms validation=7.4 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=372 output_tokens=25
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:59:30Z rss_mb=673 footprint_mb=235 available_mb=unavailable | after_context_ready@2026-12-03T22:59:30Z rss_mb=673 footprint_mb=235 available_mb=unavailable | before_prefill@2026-12-03T22:59:30Z rss_mb=673 footprint_mb=235 available_mb=unavailable | after_prefill@2026-12-03T22:59:37Z rss_mb=643 footprint_mb=232 available_mb=unavailable | generation_0@2026-12-03T22:59:37Z rss_mb=643 footprint_mb=232 available_mb=unavailable | after_generation@2026-12-03T22:59:43Z rss_mb=660 footprint_mb=235 available_mb=unavailable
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
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A47E8BD9-9D76-448C-BB70-09B20C2A1E60 status=failed started=2026-12-03T22:59:43Z finished=2026-12-03T22:59:57Z
json_attempt_id=A47E8BD9-9D76-448C-BB70-09B20C2A1E60 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=14484.0 ms
load=0.0 ms prefill=8552.7 ms
first_token=8682.0 ms generation=5841.4 ms total_runtime=14449.5 ms
json_decode=0.4 ms validation=11.3 ms
system_tokens=309 fixed_prompt_tokens=367 text_budget_tokens=1169 input_limit=1536
input_tokens=386 output_tokens=25
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:59:43Z rss_mb=662 footprint_mb=235 available_mb=unavailable | after_context_ready@2026-12-03T22:59:43Z rss_mb=662 footprint_mb=235 available_mb=unavailable | before_prefill@2026-12-03T22:59:43Z rss_mb=672 footprint_mb=235 available_mb=unavailable | after_prefill@2026-12-03T22:59:51Z rss_mb=662 footprint_mb=232 available_mb=unavailable | generation_0@2026-12-03T22:59:51Z rss_mb=662 footprint_mb=232 available_mb=unavailable | after_generation@2026-12-03T22:59:57Z rss_mb=673 footprint_mb=235 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## conversational_prefix: PASS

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
  "title" : "Забрать посылку"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{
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
attempt_id=4B1972D1-9E4A-4D0A-BFF3-5E52A051E4D2 status=success started=2026-12-03T22:59:57Z finished=2026-12-03T23:00:16Z
json_attempt_id=4B1972D1-9E4A-4D0A-BFF3-5E52A051E4D2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19088.0 ms
load=0.0 ms prefill=10306.4 ms
first_token=10442.4 ms generation=8387.2 ms total_runtime=18767.2 ms
json_decode=13.9 ms validation=276.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=390 output_tokens=38
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T22:59:57Z rss_mb=673 footprint_mb=235 available_mb=unavailable | after_context_ready@2026-12-03T22:59:57Z rss_mb=673 footprint_mb=235 available_mb=unavailable | before_prefill@2026-12-03T22:59:57Z rss_mb=674 footprint_mb=235 available_mb=unavailable | after_prefill@2026-12-03T23:00:08Z rss_mb=613 footprint_mb=233 available_mb=unavailable | generation_0@2026-12-03T23:00:08Z rss_mb=613 footprint_mb=233 available_mb=unavailable | after_generation@2026-12-03T23:00:16Z rss_mb=662 footprint_mb=236 available_mb=unavailable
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
attempt_id=5AE84B39-16B9-473D-A5FE-96855332EB2D status=success started=2026-12-03T23:00:16Z finished=2026-12-03T23:00:43Z
json_attempt_id=5AE84B39-16B9-473D-A5FE-96855332EB2D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=26881.8 ms
load=0.0 ms prefill=7630.7 ms
first_token=7753.0 ms generation=19064.2 ms total_runtime=26777.4 ms
json_decode=8.2 ms validation=58.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=36
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:00:16Z rss_mb=664 footprint_mb=237 available_mb=unavailable | after_context_ready@2026-12-03T23:00:16Z rss_mb=664 footprint_mb=237 available_mb=unavailable | before_prefill@2026-12-03T23:00:16Z rss_mb=674 footprint_mb=237 available_mb=unavailable | after_prefill@2026-12-03T23:00:24Z rss_mb=648 footprint_mb=234 available_mb=unavailable | generation_0@2026-12-03T23:00:24Z rss_mb=648 footprint_mb=234 available_mb=unavailable | after_generation@2026-12-03T23:00:43Z rss_mb=625 footprint_mb=237 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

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
 "schedule": {
"type": "none"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F6A84A80-7BCF-417F-A59C-471A40C8F70D status=success started=2026-12-03T23:00:43Z finished=2026-12-03T23:00:53Z
json_attempt_id=F6A84A80-7BCF-417F-A59C-471A40C8F70D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=10245.1 ms
load=0.0 ms prefill=6837.8 ms
first_token=6992.5 ms generation=3241.8 ms total_runtime=10182.8 ms
json_decode=0.2 ms validation=38.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=375 output_tokens=18
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:00:43Z rss_mb=628 footprint_mb=237 available_mb=unavailable | after_context_ready@2026-12-03T23:00:43Z rss_mb=628 footprint_mb=237 available_mb=unavailable | before_prefill@2026-12-03T23:00:43Z rss_mb=639 footprint_mb=237 available_mb=unavailable | after_prefill@2026-12-03T23:00:50Z rss_mb=662 footprint_mb=234 available_mb=unavailable | generation_0@2026-12-03T23:00:50Z rss_mb=662 footprint_mb=234 available_mb=unavailable | after_generation@2026-12-03T23:00:53Z rss_mb=673 footprint_mb=237 available_mb=unavailable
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
{
 "schedule": {
 "type": "once",
 "day": "2027-01-12"
},"calendar": true
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F0960134-EABA-429F-9AA8-65BD87F23865 status=success started=2026-12-03T23:00:53Z finished=2026-12-03T23:01:09Z
json_attempt_id=F0960134-EABA-429F-9AA8-65BD87F23865 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=15180.4 ms
load=0.0 ms prefill=7323.1 ms
first_token=7411.8 ms generation=7763.9 ms total_runtime=15124.4 ms
json_decode=1.3 ms validation=36.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=390 output_tokens=39
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:00:54Z rss_mb=673 footprint_mb=237 available_mb=unavailable | after_context_ready@2026-12-03T23:00:54Z rss_mb=673 footprint_mb=237 available_mb=unavailable | before_prefill@2026-12-03T23:00:54Z rss_mb=673 footprint_mb=237 available_mb=unavailable | after_prefill@2026-12-03T23:01:01Z rss_mb=660 footprint_mb=234 available_mb=unavailable | generation_0@2026-12-03T23:01:01Z rss_mb=660 footprint_mb=234 available_mb=unavailable | after_generation@2026-12-03T23:01:09Z rss_mb=673 footprint_mb=237 available_mb=unavailable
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
{
 "schedule": {
 "type": "once",
 "day": "tomorrow",
 "time": "16:25"
},"alarm": false,"calendar": false}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D72ABCA2-DCD0-4A86-8C25-5B6AD538C6CC status=success started=2026-12-03T23:01:09Z finished=2026-12-03T23:01:29Z
json_attempt_id=D72ABCA2-DCD0-4A86-8C25-5B6AD538C6CC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=20080.3 ms
load=0.0 ms prefill=9381.8 ms
first_token=9527.7 ms generation=10551.7 ms total_runtime=20001.8 ms
json_decode=0.9 ms validation=47.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=392 output_tokens=45
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:01:09Z rss_mb=674 footprint_mb=237 available_mb=unavailable | after_context_ready@2026-12-03T23:01:09Z rss_mb=674 footprint_mb=237 available_mb=unavailable | before_prefill@2026-12-03T23:01:09Z rss_mb=674 footprint_mb=237 available_mb=unavailable | after_prefill@2026-12-03T23:01:18Z rss_mb=646 footprint_mb=235 available_mb=unavailable | generation_0@2026-12-03T23:01:18Z rss_mb=646 footprint_mb=235 available_mb=unavailable | after_generation@2026-12-03T23:01:29Z rss_mb=661 footprint_mb=238 available_mb=unavailable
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
 "schedule": {
"type": "once",
"time": "07:40"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=6F43A961-DAFE-430D-ADA5-24B4C188A405 status=success started=2026-12-03T23:01:29Z finished=2026-12-03T23:01:42Z
json_attempt_id=6F43A961-DAFE-430D-ADA5-24B4C188A405 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13486.8 ms
load=0.0 ms prefill=7951.1 ms
first_token=8069.8 ms generation=5405.8 ms total_runtime=13424.7 ms
json_decode=0.3 ms validation=37.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=29
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:01:29Z rss_mb=663 footprint_mb=239 available_mb=unavailable | after_context_ready@2026-12-03T23:01:29Z rss_mb=663 footprint_mb=239 available_mb=unavailable | before_prefill@2026-12-03T23:01:29Z rss_mb=674 footprint_mb=239 available_mb=unavailable | after_prefill@2026-12-03T23:01:37Z rss_mb=664 footprint_mb=235 available_mb=unavailable | generation_0@2026-12-03T23:01:37Z rss_mb=664 footprint_mb=235 available_mb=unavailable | after_generation@2026-12-03T23:01:42Z rss_mb=675 footprint_mb=238 available_mb=unavailable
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
{
 "schedule": {
"type": "after",
"minutes": 95
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9F4A29DB-E48B-42B7-8A27-E1F9DEC3097E status=success started=2026-12-03T23:01:42Z finished=2026-12-03T23:01:55Z
json_attempt_id=9F4A29DB-E48B-42B7-8A27-E1F9DEC3097E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12306.9 ms
load=0.0 ms prefill=6952.2 ms
first_token=7051.4 ms generation=5231.3 ms total_runtime=12235.2 ms
json_decode=0.6 ms validation=47.3 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=25
resident_mb=675 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:01:42Z rss_mb=675 footprint_mb=239 available_mb=unavailable | after_context_ready@2026-12-03T23:01:42Z rss_mb=675 footprint_mb=239 available_mb=unavailable | before_prefill@2026-12-03T23:01:42Z rss_mb=675 footprint_mb=239 available_mb=unavailable | after_prefill@2026-12-03T23:01:49Z rss_mb=645 footprint_mb=237 available_mb=unavailable | generation_0@2026-12-03T23:01:49Z rss_mb=645 footprint_mb=237 available_mb=unavailable | after_generation@2026-12-03T23:01:55Z rss_mb=660 footprint_mb=240 available_mb=unavailable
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
attempt_id=D1A2A95E-31EE-49DF-89D1-137CF3BDD573 status=success started=2026-12-03T23:01:55Z finished=2026-12-03T23:02:14Z
json_attempt_id=D1A2A95E-31EE-49DF-89D1-137CF3BDD573 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19079.0 ms
load=0.0 ms prefill=8191.3 ms
first_token=8344.8 ms generation=10647.9 ms total_runtime=18950.4 ms
json_decode=2.3 ms validation=61.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=42
resident_mb=662 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:01:55Z rss_mb=662 footprint_mb=240 available_mb=unavailable | after_context_ready@2026-12-03T23:01:55Z rss_mb=662 footprint_mb=240 available_mb=unavailable | before_prefill@2026-12-03T23:01:55Z rss_mb=673 footprint_mb=240 available_mb=unavailable | after_prefill@2026-12-03T23:02:03Z rss_mb=647 footprint_mb=238 available_mb=unavailable | generation_0@2026-12-03T23:02:03Z rss_mb=647 footprint_mb=238 available_mb=unavailable | after_generation@2026-12-03T23:02:14Z rss_mb=658 footprint_mb=241 available_mb=unavailable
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
attempt_id=1DD4ECA2-B713-476B-8422-BC69D538820A status=success started=2026-12-03T23:02:14Z finished=2026-12-03T23:02:41Z
json_attempt_id=1DD4ECA2-B713-476B-8422-BC69D538820A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=27644.7 ms
load=0.0 ms prefill=8638.1 ms
first_token=8811.4 ms generation=18203.5 ms total_runtime=27087.4 ms
json_decode=109.9 ms validation=318.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=376 output_tokens=32
resident_mb=660 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:02:14Z rss_mb=660 footprint_mb=241 available_mb=unavailable | after_context_ready@2026-12-03T23:02:14Z rss_mb=660 footprint_mb=241 available_mb=unavailable | before_prefill@2026-12-03T23:02:14Z rss_mb=671 footprint_mb=241 available_mb=unavailable | after_prefill@2026-12-03T23:02:22Z rss_mb=648 footprint_mb=238 available_mb=unavailable | generation_0@2026-12-03T23:02:22Z rss_mb=648 footprint_mb=238 available_mb=unavailable | after_generation@2026-12-03T23:02:41Z rss_mb=625 footprint_mb=241 available_mb=unavailable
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
 "schedule": {
"type": "interval",
"unit": "hours",
"every": 3
},"calendar": false
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8F12CEDD-022A-4D61-9093-C6D2E34D1F15 status=success started=2026-12-03T23:02:41Z finished=2026-12-03T23:02:58Z
json_attempt_id=8F12CEDD-022A-4D61-9093-C6D2E34D1F15 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16500.5 ms
load=0.0 ms prefill=8495.4 ms
first_token=8894.7 ms generation=7609.6 ms total_runtime=16422.4 ms
json_decode=0.7 ms validation=42.7 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=383 output_tokens=35
resident_mb=659 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:02:42Z rss_mb=606 footprint_mb=242 available_mb=unavailable | after_context_ready@2026-12-03T23:02:42Z rss_mb=606 footprint_mb=242 available_mb=unavailable | before_prefill@2026-12-03T23:02:42Z rss_mb=617 footprint_mb=242 available_mb=unavailable | after_prefill@2026-12-03T23:02:50Z rss_mb=646 footprint_mb=239 available_mb=unavailable | generation_0@2026-12-03T23:02:50Z rss_mb=646 footprint_mb=239 available_mb=unavailable | after_generation@2026-12-03T23:02:58Z rss_mb=659 footprint_mb=242 available_mb=unavailable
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
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1F29943F-5633-4706-BFA1-3F0092E5AB94 status=failed started=2026-12-03T23:02:58Z finished=2026-12-03T23:03:14Z
json_attempt_id=1F29943F-5633-4706-BFA1-3F0092E5AB94 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=16042.2 ms
load=0.0 ms prefill=9948.0 ms
first_token=10266.3 ms generation=5974.7 ms total_runtime=16000.1 ms
json_decode=4.8 ms validation=16.9 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=661 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:02:58Z rss_mb=661 footprint_mb=242 available_mb=unavailable | after_context_ready@2026-12-03T23:02:58Z rss_mb=661 footprint_mb=242 available_mb=unavailable | before_prefill@2026-12-03T23:02:58Z rss_mb=672 footprint_mb=242 available_mb=unavailable | after_prefill@2026-12-03T23:03:08Z rss_mb=594 footprint_mb=240 available_mb=unavailable | generation_0@2026-12-03T23:03:08Z rss_mb=594 footprint_mb=240 available_mb=unavailable | after_generation@2026-12-03T23:03:14Z rss_mb=660 footprint_mb=242 available_mb=unavailable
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
attempt_id=C645DBA6-FD2A-4F41-B9BD-F1D681FFA9B9 status=failed started=2026-12-03T23:03:14Z finished=2026-12-03T23:03:27Z
json_attempt_id=C645DBA6-FD2A-4F41-B9BD-F1D681FFA9B9 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13418.9 ms
load=0.0 ms prefill=7352.6 ms
first_token=7508.5 ms generation=5937.3 ms total_runtime=13378.5 ms
json_decode=0.4 ms validation=10.0 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=382 output_tokens=25
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:03:14Z rss_mb=662 footprint_mb=242 available_mb=unavailable | after_context_ready@2026-12-03T23:03:14Z rss_mb=662 footprint_mb=242 available_mb=unavailable | before_prefill@2026-12-03T23:03:14Z rss_mb=673 footprint_mb=242 available_mb=unavailable | after_prefill@2026-12-03T23:03:22Z rss_mb=663 footprint_mb=239 available_mb=unavailable | generation_0@2026-12-03T23:03:22Z rss_mb=663 footprint_mb=239 available_mb=unavailable | after_generation@2026-12-03T23:03:27Z rss_mb=673 footprint_mb=242 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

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
attempt_id=65A13FB3-B226-424D-A801-828901423011 status=failed started=2026-12-03T23:03:27Z finished=2026-12-03T23:03:41Z
json_attempt_id=65A13FB3-B226-424D-A801-828901423011 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=13349.4 ms
load=0.0 ms prefill=8164.0 ms
first_token=8287.7 ms generation=5087.9 ms total_runtime=13306.6 ms
json_decode=0.3 ms validation=9.5 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=379 output_tokens=25
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:03:28Z rss_mb=673 footprint_mb=242 available_mb=unavailable | after_context_ready@2026-12-03T23:03:28Z rss_mb=673 footprint_mb=242 available_mb=unavailable | before_prefill@2026-12-03T23:03:28Z rss_mb=674 footprint_mb=242 available_mb=unavailable | after_prefill@2026-12-03T23:03:36Z rss_mb=664 footprint_mb=239 available_mb=unavailable | generation_0@2026-12-03T23:03:36Z rss_mb=664 footprint_mb=239 available_mb=unavailable | after_generation@2026-12-03T23:03:41Z rss_mb=642 footprint_mb=243 available_mb=unavailable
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
Error: ContractError(code: "date_past", detail: "Past source date")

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
attempt_id=F8BCEB75-BC08-48E1-9FD0-7472E1E74C6F status=failed started=2026-12-03T23:03:41Z finished=2026-12-03T23:03:53Z
json_attempt_id=F8BCEB75-BC08-48E1-9FD0-7472E1E74C6F json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12405.1 ms
load=0.0 ms prefill=6981.9 ms
first_token=7071.7 ms generation=5360.2 ms total_runtime=12381.5 ms
json_decode=0.2 ms validation=6.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=25
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:03:41Z rss_mb=643 footprint_mb=243 available_mb=unavailable | after_context_ready@2026-12-03T23:03:41Z rss_mb=643 footprint_mb=243 available_mb=unavailable | before_prefill@2026-12-03T23:03:41Z rss_mb=643 footprint_mb=243 available_mb=unavailable | after_prefill@2026-12-03T23:03:48Z rss_mb=664 footprint_mb=240 available_mb=unavailable | generation_0@2026-12-03T23:03:48Z rss_mb=664 footprint_mb=240 available_mb=unavailable | after_generation@2026-12-03T23:03:53Z rss_mb=662 footprint_mb=243 available_mb=unavailable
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
attempt_id=E83649F2-ED30-40FE-B0B9-6C7A532FD3D7 status=failed started=2026-12-03T23:03:53Z finished=2026-12-03T23:04:06Z
json_attempt_id=E83649F2-ED30-40FE-B0B9-6C7A532FD3D7 json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=12458.3 ms
load=0.0 ms prefill=7210.3 ms
first_token=7393.4 ms generation=5106.8 ms total_runtime=12432.8 ms
json_decode=0.2 ms validation=8.8 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=380 output_tokens=25
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:03:53Z rss_mb=662 footprint_mb=243 available_mb=unavailable | after_context_ready@2026-12-03T23:03:53Z rss_mb=662 footprint_mb=243 available_mb=unavailable | before_prefill@2026-12-03T23:03:53Z rss_mb=673 footprint_mb=243 available_mb=unavailable | after_prefill@2026-12-03T23:04:01Z rss_mb=650 footprint_mb=241 available_mb=unavailable | generation_0@2026-12-03T23:04:01Z rss_mb=650 footprint_mb=241 available_mb=unavailable | after_generation@2026-12-03T23:04:06Z rss_mb=672 footprint_mb=244 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## heldout_r06: RUNTIME_FAILURE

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
Error: runtime_timeout: The local model took too long to respond.

Differences: Inference did not complete: runtime_timeout

Original generation (before Swift normalization):
```json
{
 "schedule": {
"type": "reject",
"reason
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2A902E35-CF07-467D-87F7-9DD371CBAA0A status=failed started=2026-12-03T23:04:06Z finished=2026-12-03T23:05:10Z
json_attempt_id=2A902E35-CF07-467D-87F7-9DD371CBAA0A json_is_current=true
engine=Local LLM stage=jsonDecoding code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=64756.8 ms
load=0.0 ms prefill=8289.9 ms
first_token=8395.8 ms generation=55222.4 ms total_runtime=64725.0 ms
json_decode=unavailable validation=unavailable
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=385 output_tokens=18
resident_mb=673 termination=runtime_timeout native_status=0
runtime_state=idle model_retained=false
model_cold=false recovery=unloaded_after_failure_no_retry
memory_samples=before_load@2026-12-03T23:04:06Z rss_mb=673 footprint_mb=244 available_mb=unavailable | after_context_ready@2026-12-03T23:04:06Z rss_mb=673 footprint_mb=244 available_mb=unavailable | before_prefill@2026-12-03T23:04:06Z rss_mb=673 footprint_mb=244 available_mb=unavailable | after_prefill@2026-12-03T23:04:14Z rss_mb=655 footprint_mb=240 available_mb=unavailable | generation_0@2026-12-03T23:04:14Z rss_mb=655 footprint_mb=240 available_mb=unavailable | failed_native_operation@2026-12-03T23:05:09Z rss_mb=531 footprint_mb=244 available_mb=unavailable | after_unload@2026-12-03T23:05:10Z rss_mb=60 footprint_mb=107 available_mb=unavailable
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
 "schedule": {
"type": "reject",
"reason": "ambiguous"
}
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B8CEBCD1-BF14-46CC-85C2-FD0DD0732A16 status=failed started=2026-12-03T23:05:11Z finished=2026-12-03T23:05:30Z
json_attempt_id=B8CEBCD1-BF14-46CC-85C2-FD0DD0732A16 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=19354.1 ms
load=1198.7 ms prefill=13103.4 ms
first_token=14459.0 ms generation=4898.5 ms total_runtime=19237.8 ms
json_decode=16.7 ms validation=24.2 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=389 output_tokens=25
resident_mb=681 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T23:05:11Z rss_mb=63 footprint_mb=107 available_mb=unavailable | after_weights_load@2026-12-03T23:05:12Z rss_mb=622 footprint_mb=129 available_mb=unavailable | after_context_ready@2026-12-03T23:05:12Z rss_mb=674 footprint_mb=176 available_mb=unavailable | before_prefill@2026-12-03T23:05:12Z rss_mb=675 footprint_mb=176 available_mb=unavailable | after_prefill@2026-12-03T23:05:25Z rss_mb=616 footprint_mb=235 available_mb=unavailable | generation_0@2026-12-03T23:05:25Z rss_mb=616 footprint_mb=235 available_mb=unavailable | after_generation@2026-12-03T23:05:30Z rss_mb=681 footprint_mb=241 available_mb=unavailable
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
attempt_id=B5F70D02-CCEB-4B8C-BDE7-883911DB78BD status=failed started=2026-12-03T23:05:30Z finished=2026-12-03T23:05:42Z
json_attempt_id=B5F70D02-CCEB-4B8C-BDE7-883911DB78BD json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=typed-v5 grammar_profile=typed-v6 sampler=greedy
request_total=11938.7 ms
load=0.0 ms prefill=7358.5 ms
first_token=7440.9 ms generation=4514.3 ms total_runtime=11905.0 ms
json_decode=1.7 ms validation=9.1 ms
system_tokens=309 fixed_prompt_tokens=366 text_budget_tokens=1170 input_limit=1536
input_tokens=384 output_tokens=25
resident_mb=687 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:05:30Z rss_mb=683 footprint_mb=241 available_mb=unavailable | after_context_ready@2026-12-03T23:05:30Z rss_mb=683 footprint_mb=241 available_mb=unavailable | before_prefill@2026-12-03T23:05:30Z rss_mb=691 footprint_mb=241 available_mb=unavailable | after_prefill@2026-12-03T23:05:37Z rss_mb=676 footprint_mb=237 available_mb=unavailable | generation_0@2026-12-03T23:05:37Z rss_mb=676 footprint_mb=237 available_mb=unavailable | after_generation@2026-12-03T23:05:42Z rss_mb=687 footprint_mb=240 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
