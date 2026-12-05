# LLM Lab 2026-12-03T23-05-48Z-1984B3ED

Contract: spans-v5. Fixed contexts; exact final draft comparison.

Correct: 67/67 (100.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 49 |
| SAFE_REJECTION | 18 |
| FALSE_REJECTION | 0 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 67/67. Runtime mean: 8324.0 ms; median: 7845.7 ms; p95 (nearest rank): 13140.0 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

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
| invalid | 6 | 6 |
| midnight | 2 | 2 |
| preferences | 5 | 5 |
| relative | 3 | 3 |
| repeat | 6 | 6 |
| speech_spacing | 4 | 4 |
| timezone | 1 | 1 |
| undated | 3 | 3 |
| weekly | 8 | 8 |
| word_order | 3 | 3 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | PASS |
| undated_call | PASS |
| undated_clean | PASS |
| tomorrow_milk_late_clock | PASS |
| tomorrow_bread_early_clock | PASS |
| speech_spaced_noon | PASS |
| speech_clean_noon | PASS |
| speech_spaced_nine_thirty | PASS |
| speech_spaced_fourteen | PASS |
| day_after_tomorrow | PASS |
| today_future | PASS |
| clock_evening_alarm | PASS |
| clock_morning_rollover | PASS |
| midnight_rollover | PASS |
| midnight_tomorrow | PASS |
| december_day | PASS |
| december_exact | PASS |
| relative_45 | PASS |
| relative_ten_words | PASS |
| relative_hour | PASS |
| weekly_monday | PASS |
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
| heldout_r06 | SAFE_REJECTION |
| heldout_r07 | SAFE_REJECTION |
| heldout_r08 | SAFE_REJECTION |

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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=892272D9-B502-4F4C-A065-2DB0805F93A9 status=success started=2026-12-03T23:05:48Z finished=2026-12-03T23:05:55Z
json_attempt_id=892272D9-B502-4F4C-A065-2DB0805F93A9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6932.3 ms
load=883.4 ms prefill=4267.2 ms
first_token=5845.9 ms generation=1046.7 ms total_runtime=6813.1 ms
json_decode=0.4 ms validation=36.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=242 output_tokens=6
resident_mb=727 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T23:05:49Z rss_mb=13 footprint_mb=8 available_mb=unavailable | after_weights_load@2026-12-03T23:05:50Z rss_mb=673 footprint_mb=101 available_mb=unavailable | after_context_ready@2026-12-03T23:05:50Z rss_mb=718 footprint_mb=146 available_mb=unavailable | before_prefill@2026-12-03T23:05:50Z rss_mb=719 footprint_mb=146 available_mb=unavailable | after_prefill@2026-12-03T23:05:54Z rss_mb=688 footprint_mb=186 available_mb=unavailable | generation_0@2026-12-03T23:05:54Z rss_mb=688 footprint_mb=186 available_mb=unavailable | after_generation@2026-12-03T23:05:55Z rss_mb=727 footprint_mb=193 available_mb=unavailable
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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BB7E8C01-C8CD-49C9-A529-75DCFF97076E status=success started=2026-12-03T23:05:55Z finished=2026-12-03T23:06:01Z
json_attempt_id=BB7E8C01-C8CD-49C9-A529-75DCFF97076E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5145.5 ms
load=0.0 ms prefill=4098.4 ms
first_token=4155.3 ms generation=974.2 ms total_runtime=5081.2 ms
json_decode=0.2 ms validation=49.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=245 output_tokens=6
resident_mb=729 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:05:55Z rss_mb=728 footprint_mb=193 available_mb=unavailable | after_context_ready@2026-12-03T23:05:55Z rss_mb=728 footprint_mb=193 available_mb=unavailable | before_prefill@2026-12-03T23:05:55Z rss_mb=728 footprint_mb=193 available_mb=unavailable | after_prefill@2026-12-03T23:06:00Z rss_mb=718 footprint_mb=191 available_mb=unavailable | generation_0@2026-12-03T23:06:00Z rss_mb=718 footprint_mb=191 available_mb=unavailable | after_generation@2026-12-03T23:06:01Z rss_mb=729 footprint_mb=194 available_mb=unavailable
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
  	}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=02C4D246-3B33-4105-862E-1B02F486FF17 status=success started=2026-12-03T23:06:01Z finished=2026-12-03T23:06:06Z
json_attempt_id=02C4D246-3B33-4105-862E-1B02F486FF17 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=27 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5175.0 ms
load=0.0 ms prefill=3889.5 ms
first_token=3964.8 ms generation=1241.5 ms total_runtime=5140.9 ms
json_decode=0.2 ms validation=14.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=241 output_tokens=6
resident_mb=730 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:01Z rss_mb=708 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T23:06:01Z rss_mb=708 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T23:06:01Z rss_mb=708 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T23:06:05Z rss_mb=696 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T23:06:05Z rss_mb=696 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T23:06:06Z rss_mb=730 footprint_mb=195 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DE8B011A-2CF9-41E4-81EF-36360C03FBD4 status=success started=2026-12-03T23:06:06Z finished=2026-12-03T23:06:13Z
json_attempt_id=DE8B011A-2CF9-41E4-81EF-36360C03FBD4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7709.1 ms
load=0.0 ms prefill=4734.4 ms
first_token=4797.2 ms generation=2934.2 ms total_runtime=7676.8 ms
json_decode=0.3 ms validation=21.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=17
resident_mb=730 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:06Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T23:06:06Z rss_mb=730 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T23:06:06Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T23:06:11Z rss_mb=712 footprint_mb=192 available_mb=unavailable | generation_0@2026-12-03T23:06:11Z rss_mb=712 footprint_mb=192 available_mb=unavailable | after_generation@2026-12-03T23:06:13Z rss_mb=730 footprint_mb=195 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_bread_early_clock: PASS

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
  "title" : "Купить хлеб"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=65ABB1BE-EC8F-4EC2-A02C-2694BB448209 status=success started=2026-12-03T23:06:13Z finished=2026-12-03T23:06:21Z
json_attempt_id=65ABB1BE-EC8F-4EC2-A02C-2694BB448209 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7815.6 ms
load=0.0 ms prefill=4409.7 ms
first_token=4477.4 ms generation=3363.7 ms total_runtime=7781.6 ms
json_decode=0.3 ms validation=23.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=249 output_tokens=17
resident_mb=730 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:14Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T23:06:14Z rss_mb=730 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T23:06:14Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T23:06:18Z rss_mb=712 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T23:06:18Z rss_mb=712 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T23:06:21Z rss_mb=730 footprint_mb=195 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 12:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2516C4E3-5572-4867-BC23-D265BC3AAE3C status=success started=2026-12-03T23:06:21Z finished=2026-12-03T23:06:29Z
json_attempt_id=2516C4E3-5572-4867-BC23-D265BC3AAE3C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7708.0 ms
load=0.0 ms prefill=4039.6 ms
first_token=4107.2 ms generation=3615.3 ms total_runtime=7675.9 ms
json_decode=0.2 ms validation=17.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=256 output_tokens=19
resident_mb=730 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:21Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T23:06:21Z rss_mb=730 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T23:06:21Z rss_mb=730 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T23:06:25Z rss_mb=720 footprint_mb=193 available_mb=unavailable | generation_0@2026-12-03T23:06:25Z rss_mb=720 footprint_mb=193 available_mb=unavailable | after_generation@2026-12-03T23:06:29Z rss_mb=725 footprint_mb=197 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 12:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3AB7EE43-68EE-40B3-94A7-110B24782FB2 status=success started=2026-12-03T23:06:29Z finished=2026-12-03T23:06:38Z
json_attempt_id=3AB7EE43-68EE-40B3-94A7-110B24782FB2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8487.2 ms
load=0.0 ms prefill=4455.0 ms
first_token=4580.9 ms generation=3966.6 ms total_runtime=8432.3 ms
json_decode=0.4 ms validation=43.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=256 output_tokens=19
resident_mb=725 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:29Z rss_mb=725 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T23:06:29Z rss_mb=725 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T23:06:29Z rss_mb=725 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T23:06:34Z rss_mb=671 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T23:06:34Z rss_mb=671 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T23:06:37Z rss_mb=705 footprint_mb=198 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 9:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3EB24F65-A665-4BB0-B452-7469D18F115A status=success started=2026-12-03T23:06:38Z finished=2026-12-03T23:06:47Z
json_attempt_id=3EB24F65-A665-4BB0-B452-7469D18F115A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9355.4 ms
load=0.0 ms prefill=5364.9 ms
first_token=5459.7 ms generation=3882.4 ms total_runtime=9321.0 ms
json_decode=0.6 ms validation=20.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=18
resident_mb=706 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:38Z rss_mb=706 footprint_mb=198 available_mb=unavailable | after_context_ready@2026-12-03T23:06:38Z rss_mb=706 footprint_mb=198 available_mb=unavailable | before_prefill@2026-12-03T23:06:38Z rss_mb=706 footprint_mb=198 available_mb=unavailable | after_prefill@2026-12-03T23:06:43Z rss_mb=694 footprint_mb=198 available_mb=unavailable | generation_0@2026-12-03T23:06:43Z rss_mb=694 footprint_mb=198 available_mb=unavailable | after_generation@2026-12-03T23:06:47Z rss_mb=700 footprint_mb=201 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 14:05"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C23EA3CD-02FB-4E68-A50C-472E255C068A status=success started=2026-12-03T23:06:47Z finished=2026-12-03T23:06:56Z
json_attempt_id=C23EA3CD-02FB-4E68-A50C-472E255C068A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8812.8 ms
load=0.0 ms prefill=4908.6 ms
first_token=5016.4 ms generation=3832.0 ms total_runtime=8778.6 ms
json_decode=0.3 ms validation=23.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=19
resident_mb=704 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:47Z rss_mb=701 footprint_mb=201 available_mb=unavailable | after_context_ready@2026-12-03T23:06:47Z rss_mb=701 footprint_mb=201 available_mb=unavailable | before_prefill@2026-12-03T23:06:47Z rss_mb=699 footprint_mb=201 available_mb=unavailable | after_prefill@2026-12-03T23:06:52Z rss_mb=693 footprint_mb=199 available_mb=unavailable | generation_0@2026-12-03T23:06:52Z rss_mb=693 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T23:06:56Z rss_mb=704 footprint_mb=202 available_mb=unavailable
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
{"dateText":"Послезавтра","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=AAEB6617-CBAA-4997-9F81-FB5258324F7E status=success started=2026-12-03T23:06:56Z finished=2026-12-03T23:07:06Z
json_attempt_id=AAEB6617-CBAA-4997-9F81-FB5258324F7E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=61 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=10275.1 ms
load=0.0 ms prefill=5397.2 ms
first_token=5477.1 ms generation=4794.0 ms total_runtime=10232.9 ms
json_decode=0.3 ms validation=26.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=21
resident_mb=704 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:06:56Z rss_mb=704 footprint_mb=202 available_mb=unavailable | after_context_ready@2026-12-03T23:06:56Z rss_mb=704 footprint_mb=202 available_mb=unavailable | before_prefill@2026-12-03T23:06:56Z rss_mb=701 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T23:07:01Z rss_mb=681 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T23:07:01Z rss_mb=681 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T23:07:06Z rss_mb=661 footprint_mb=202 available_mb=unavailable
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
{"dateText":"Сегодня","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=68EA116C-C08C-4EA8-83C4-EF3A0B960CA1 status=success started=2026-12-03T23:07:06Z finished=2026-12-03T23:07:13Z
json_attempt_id=68EA116C-C08C-4EA8-83C4-EF3A0B960CA1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7254.1 ms
load=0.0 ms prefill=4062.6 ms
first_token=4185.9 ms generation=3094.0 ms total_runtime=7224.3 ms
json_decode=0.4 ms validation=18.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=18
resident_mb=662 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:06Z rss_mb=662 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T23:07:06Z rss_mb=662 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T23:07:06Z rss_mb=671 footprint_mb=202 available_mb=unavailable | after_prefill@2026-12-03T23:07:10Z rss_mb=659 footprint_mb=200 available_mb=unavailable | generation_0@2026-12-03T23:07:10Z rss_mb=659 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T23:07:13Z rss_mb=650 footprint_mb=203 available_mb=unavailable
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
{"timeText":"на 8 вечера"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9980E16A-73B9-4B05-81DE-3DA3DAB756A0 status=success started=2026-12-03T23:07:13Z finished=2026-12-03T23:07:20Z
json_attempt_id=9980E16A-73B9-4B05-81DE-3DA3DAB756A0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6236.7 ms
load=0.0 ms prefill=4448.9 ms
first_token=4565.3 ms generation=1697.2 ms total_runtime=6187.3 ms
json_decode=0.2 ms validation=30.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=248 output_tokens=9
resident_mb=676 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:13Z rss_mb=651 footprint_mb=203 available_mb=unavailable | after_context_ready@2026-12-03T23:07:13Z rss_mb=651 footprint_mb=203 available_mb=unavailable | before_prefill@2026-12-03T23:07:13Z rss_mb=652 footprint_mb=203 available_mb=unavailable | after_prefill@2026-12-03T23:07:18Z rss_mb=646 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T23:07:18Z rss_mb=646 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T23:07:19Z rss_mb=676 footprint_mb=204 available_mb=unavailable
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
{"timeText":"В 8 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=79FED2F2-C7A3-4732-8564-C4D0319ED634 status=success started=2026-12-03T23:07:20Z finished=2026-12-03T23:07:25Z
json_attempt_id=79FED2F2-C7A3-4732-8564-C4D0319ED634 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5379.0 ms
load=0.0 ms prefill=3860.3 ms
first_token=3930.3 ms generation=1479.4 ms total_runtime=5350.3 ms
json_decode=0.2 ms validation=18.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=248 output_tokens=9
resident_mb=677 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:20Z rss_mb=677 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T23:07:20Z rss_mb=677 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T23:07:20Z rss_mb=677 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T23:07:23Z rss_mb=659 footprint_mb=201 available_mb=unavailable | generation_0@2026-12-03T23:07:23Z rss_mb=659 footprint_mb=201 available_mb=unavailable | after_generation@2026-12-03T23:07:25Z rss_mb=677 footprint_mb=204 available_mb=unavailable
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
{"timeText":"В 00:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E07C54E6-CD34-4CB2-96C1-9231804F9441 status=success started=2026-12-03T23:07:25Z finished=2026-12-03T23:07:31Z
json_attempt_id=E07C54E6-CD34-4CB2-96C1-9231804F9441 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=40 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6271.4 ms
load=0.0 ms prefill=4085.1 ms
first_token=4166.3 ms generation=2126.3 ms total_runtime=6227.7 ms
json_decode=0.4 ms validation=31.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=12
resident_mb=677 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:25Z rss_mb=677 footprint_mb=204 available_mb=unavailable | after_context_ready@2026-12-03T23:07:25Z rss_mb=677 footprint_mb=204 available_mb=unavailable | before_prefill@2026-12-03T23:07:25Z rss_mb=677 footprint_mb=204 available_mb=unavailable | after_prefill@2026-12-03T23:07:29Z rss_mb=645 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T23:07:29Z rss_mb=645 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T23:07:31Z rss_mb=668 footprint_mb=204 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в полночь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DBA3CFD1-0DCF-4094-A1B1-45EA6786A42C status=success started=2026-12-03T23:07:31Z finished=2026-12-03T23:07:38Z
json_attempt_id=DBA3CFD1-0DCF-4094-A1B1-45EA6786A42C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=62 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6854.0 ms
load=0.0 ms prefill=3816.7 ms
first_token=3906.4 ms generation=2965.8 ms total_runtime=6824.2 ms
json_decode=0.3 ms validation=18.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=19
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:31Z rss_mb=669 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T23:07:31Z rss_mb=669 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T23:07:31Z rss_mb=670 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T23:07:35Z rss_mb=660 footprint_mb=202 available_mb=unavailable | generation_0@2026-12-03T23:07:35Z rss_mb=660 footprint_mb=202 available_mb=unavailable | after_generation@2026-12-03T23:07:38Z rss_mb=669 footprint_mb=205 available_mb=unavailable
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
{"dateText":"3 декабря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C5C713E0-3B7A-4889-A95D-485444DE66B8 status=success started=2026-12-03T23:07:38Z finished=2026-12-03T23:07:44Z
json_attempt_id=C5C713E0-3B7A-4889-A95D-485444DE66B8 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5803.6 ms
load=0.0 ms prefill=4566.4 ms
first_token=4631.9 ms generation=1196.4 ms total_runtime=5778.2 ms
json_decode=0.2 ms validation=17.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=242 output_tokens=7
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:38Z rss_mb=669 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T23:07:38Z rss_mb=669 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T23:07:38Z rss_mb=669 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T23:07:43Z rss_mb=661 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T23:07:43Z rss_mb=661 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T23:07:44Z rss_mb=671 footprint_mb=205 available_mb=unavailable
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
{"dateText":"25 декабря","timeText":"в 14:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=87EAAD6F-7FE4-46F6-BC1D-FB9569607D09 status=success started=2026-12-03T23:07:44Z finished=2026-12-03T23:07:52Z
json_attempt_id=87EAAD6F-7FE4-46F6-BC1D-FB9569607D09 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8006.1 ms
load=0.0 ms prefill=4445.3 ms
first_token=4519.1 ms generation=3495.0 ms total_runtime=7965.8 ms
json_decode=0.2 ms validation=30.1 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=19
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:44Z rss_mb=671 footprint_mb=205 available_mb=unavailable | after_context_ready@2026-12-03T23:07:44Z rss_mb=671 footprint_mb=205 available_mb=unavailable | before_prefill@2026-12-03T23:07:44Z rss_mb=671 footprint_mb=205 available_mb=unavailable | after_prefill@2026-12-03T23:07:48Z rss_mb=661 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T23:07:48Z rss_mb=661 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T23:07:52Z rss_mb=671 footprint_mb=205 available_mb=unavailable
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
{"dateText":"Через 45 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=43E7B3A3-933E-42A6-B6C0-333368A37343 status=success started=2026-12-03T23:07:52Z finished=2026-12-03T23:07:59Z
json_attempt_id=43E7B3A3-933E-42A6-B6C0-333368A37343 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7475.1 ms
load=0.0 ms prefill=4890.9 ms
first_token=4999.6 ms generation=2523.0 ms total_runtime=7435.4 ms
json_decode=0.2 ms validation=26.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=11
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:52Z rss_mb=671 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T23:07:52Z rss_mb=671 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T23:07:52Z rss_mb=672 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T23:07:57Z rss_mb=662 footprint_mb=203 available_mb=unavailable | generation_0@2026-12-03T23:07:57Z rss_mb=662 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T23:07:59Z rss_mb=671 footprint_mb=206 available_mb=unavailable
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
attempt_id=FFD0247F-4DCF-4CE3-A7A1-568473F4DE79 status=success started=2026-12-03T23:07:59Z finished=2026-12-03T23:08:07Z
json_attempt_id=FFD0247F-4DCF-4CE3-A7A1-568473F4DE79 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7270.8 ms
load=0.0 ms prefill=4935.3 ms
first_token=5191.2 ms generation=2116.9 ms total_runtime=7213.8 ms
json_decode=0.7 ms validation=31.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=9
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:07:59Z rss_mb=670 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T23:07:59Z rss_mb=670 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T23:08:00Z rss_mb=663 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T23:08:04Z rss_mb=601 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T23:08:04Z rss_mb=601 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T23:08:07Z rss_mb=661 footprint_mb=206 available_mb=unavailable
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
{"dateText":"Через час"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=50C8C4F7-E83D-47D3-A278-4279DEC0D8B2 status=success started=2026-12-03T23:08:07Z finished=2026-12-03T23:08:13Z
json_attempt_id=50C8C4F7-E83D-47D3-A278-4279DEC0D8B2 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6356.3 ms
load=0.0 ms prefill=4419.3 ms
first_token=4512.2 ms generation=1852.0 ms total_runtime=6310.6 ms
json_decode=0.3 ms validation=30.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=243 output_tokens=8
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:07Z rss_mb=662 footprint_mb=206 available_mb=unavailable | after_context_ready@2026-12-03T23:08:07Z rss_mb=662 footprint_mb=206 available_mb=unavailable | before_prefill@2026-12-03T23:08:07Z rss_mb=670 footprint_mb=206 available_mb=unavailable | after_prefill@2026-12-03T23:08:11Z rss_mb=661 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T23:08:11Z rss_mb=661 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T23:08:13Z rss_mb=671 footprint_mb=207 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_monday: PASS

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
  "title" : "Надеть штаны"
}
```
Error: none

Differences: none

Original generation (before Swift normalization):
```json
{"timeText":"в 8 утра","repeatText":"Каждый понедельник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=262D116F-FF18-4523-9FD7-5B0D14FB73CB status=success started=2026-12-03T23:08:13Z finished=2026-12-03T23:08:22Z
json_attempt_id=262D116F-FF18-4523-9FD7-5B0D14FB73CB json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=73 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8832.3 ms
load=0.0 ms prefill=5438.5 ms
first_token=5568.7 ms generation=3236.1 ms total_runtime=8756.2 ms
json_decode=0.3 ms validation=60.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=17
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:13Z rss_mb=671 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T23:08:13Z rss_mb=671 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T23:08:13Z rss_mb=671 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T23:08:19Z rss_mb=661 footprint_mb=204 available_mb=unavailable | generation_0@2026-12-03T23:08:19Z rss_mb=661 footprint_mb=204 available_mb=unavailable | after_generation@2026-12-03T23:08:22Z rss_mb=672 footprint_mb=207 available_mb=unavailable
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
{"timeText":"в 14:00","repeatText":"Каждый вторник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2039D4E1-55DA-4877-A011-3AEFF0D419DC status=success started=2026-12-03T23:08:22Z finished=2026-12-03T23:08:30Z
json_attempt_id=2039D4E1-55DA-4877-A011-3AEFF0D419DC json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8155.9 ms
load=0.0 ms prefill=4659.1 ms
first_token=4739.7 ms generation=3439.9 ms total_runtime=8126.1 ms
json_decode=0.2 ms validation=19.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=252 output_tokens=20
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:22Z rss_mb=672 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T23:08:22Z rss_mb=672 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T23:08:22Z rss_mb=672 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T23:08:27Z rss_mb=662 footprint_mb=205 available_mb=unavailable | generation_0@2026-12-03T23:08:27Z rss_mb=662 footprint_mb=205 available_mb=unavailable | after_generation@2026-12-03T23:08:30Z rss_mb=672 footprint_mb=207 available_mb=unavailable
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
{"timeText":"в 20:00","repeatText":"Каждую среду"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A3B762DF-CDBC-4556-8228-865654198364 status=success started=2026-12-03T23:08:30Z finished=2026-12-03T23:08:41Z
json_attempt_id=A3B762DF-CDBC-4556-8228-865654198364 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=11325.6 ms
load=0.0 ms prefill=5031.3 ms
first_token=6608.8 ms generation=6187.3 ms total_runtime=11255.2 ms
json_decode=2.7 ms validation=45.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=19
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:30Z rss_mb=672 footprint_mb=207 available_mb=unavailable | after_context_ready@2026-12-03T23:08:30Z rss_mb=672 footprint_mb=207 available_mb=unavailable | before_prefill@2026-12-03T23:08:30Z rss_mb=673 footprint_mb=207 available_mb=unavailable | after_prefill@2026-12-03T23:08:35Z rss_mb=637 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T23:08:35Z rss_mb=637 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T23:08:41Z rss_mb=629 footprint_mb=208 available_mb=unavailable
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
{"timeText":"в 18:00","repeatText":"Каждый четверг"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1BE58C9C-8B1D-4E3F-B345-1DCAFDA02B69 status=success started=2026-12-03T23:08:42Z finished=2026-12-03T23:08:50Z
json_attempt_id=1BE58C9C-8B1D-4E3F-B345-1DCAFDA02B69 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8047.7 ms
load=0.0 ms prefill=4512.3 ms
first_token=4626.9 ms generation=3386.9 ms total_runtime=7952.2 ms
json_decode=0.2 ms validation=75.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=252 output_tokens=20
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:42Z rss_mb=632 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T23:08:42Z rss_mb=632 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T23:08:42Z rss_mb=641 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T23:08:46Z rss_mb=652 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T23:08:46Z rss_mb=652 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T23:08:50Z rss_mb=670 footprint_mb=208 available_mb=unavailable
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
{"timeText":"в 20:00","repeatText":"Каждую пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=66D6BFDD-0188-47FB-A225-B885CC6C3366 status=success started=2026-12-03T23:08:50Z finished=2026-12-03T23:08:59Z
json_attempt_id=66D6BFDD-0188-47FB-A225-B885CC6C3366 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8887.6 ms
load=0.0 ms prefill=4700.3 ms
first_token=4778.0 ms generation=4130.9 ms total_runtime=8842.7 ms
json_decode=0.3 ms validation=32.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=19
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:50Z rss_mb=670 footprint_mb=208 available_mb=unavailable | after_context_ready@2026-12-03T23:08:50Z rss_mb=670 footprint_mb=208 available_mb=unavailable | before_prefill@2026-12-03T23:08:50Z rss_mb=670 footprint_mb=208 available_mb=unavailable | after_prefill@2026-12-03T23:08:54Z rss_mb=652 footprint_mb=206 available_mb=unavailable | generation_0@2026-12-03T23:08:54Z rss_mb=652 footprint_mb=206 available_mb=unavailable | after_generation@2026-12-03T23:08:59Z rss_mb=670 footprint_mb=209 available_mb=unavailable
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
{"timeText":"в 09:00","repeatText":"Каждую субботу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=952EA5C4-4A44-42DA-8F11-0DD0E20D616C status=success started=2026-12-03T23:08:59Z finished=2026-12-03T23:09:08Z
json_attempt_id=952EA5C4-4A44-42DA-8F11-0DD0E20D616C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=64 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9651.7 ms
load=0.0 ms prefill=5239.3 ms
first_token=5336.0 ms generation=4321.4 ms total_runtime=9605.9 ms
json_decode=0.3 ms validation=31.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=19
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:08:59Z rss_mb=671 footprint_mb=209 available_mb=unavailable | after_context_ready@2026-12-03T23:08:59Z rss_mb=671 footprint_mb=209 available_mb=unavailable | before_prefill@2026-12-03T23:08:59Z rss_mb=671 footprint_mb=209 available_mb=unavailable | after_prefill@2026-12-03T23:09:04Z rss_mb=661 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T23:09:04Z rss_mb=661 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T23:09:08Z rss_mb=671 footprint_mb=209 available_mb=unavailable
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
{"timeText":"в 12:00","repeatText":"Каждое воскресенье"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0079D037-4F65-406F-B4C3-67368113E71A status=success started=2026-12-03T23:09:08Z finished=2026-12-03T23:09:16Z
json_attempt_id=0079D037-4F65-406F-B4C3-67368113E71A json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8186.8 ms
load=0.0 ms prefill=4975.1 ms
first_token=5055.2 ms generation=3137.2 ms total_runtime=8144.3 ms
json_decode=0.2 ms validation=26.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=20
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:08Z rss_mb=671 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T23:09:08Z rss_mb=671 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T23:09:08Z rss_mb=672 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T23:09:13Z rss_mb=662 footprint_mb=207 available_mb=unavailable | generation_0@2026-12-03T23:09:13Z rss_mb=662 footprint_mb=207 available_mb=unavailable | after_generation@2026-12-03T23:09:16Z rss_mb=672 footprint_mb=210 available_mb=unavailable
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
{"timeText":"в 09:00","repeatText":"Каждый понедельник и пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=33334820-5638-4B7E-99A4-2B362D6B01F3 status=success started=2026-12-03T23:09:16Z finished=2026-12-03T23:09:24Z
json_attempt_id=33334820-5638-4B7E-99A4-2B362D6B01F3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7212.7 ms
load=0.0 ms prefill=3732.7 ms
first_token=3805.8 ms generation=3417.6 ms total_runtime=7176.1 ms
json_decode=0.2 ms validation=24.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=22
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:16Z rss_mb=672 footprint_mb=210 available_mb=unavailable | after_context_ready@2026-12-03T23:09:16Z rss_mb=672 footprint_mb=210 available_mb=unavailable | before_prefill@2026-12-03T23:09:17Z rss_mb=673 footprint_mb=210 available_mb=unavailable | after_prefill@2026-12-03T23:09:20Z rss_mb=663 footprint_mb=208 available_mb=unavailable | generation_0@2026-12-03T23:09:20Z rss_mb=663 footprint_mb=208 available_mb=unavailable | after_generation@2026-12-03T23:09:24Z rss_mb=673 footprint_mb=210 available_mb=unavailable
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
{"timeText":"в 9 утра","repeatText":"Каждый день"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3F82047C-BF4C-4EF2-AB6C-790E5B579C65 status=success started=2026-12-03T23:09:24Z finished=2026-12-03T23:09:30Z
json_attempt_id=3F82047C-BF4C-4EF2-AB6C-790E5B579C65 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=63 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6582.8 ms
load=0.0 ms prefill=4063.9 ms
first_token=4149.7 ms generation=2459.5 ms total_runtime=6553.4 ms
json_decode=0.2 ms validation=19.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=249 output_tokens=17
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:24Z rss_mb=673 footprint_mb=211 available_mb=unavailable | after_context_ready@2026-12-03T23:09:24Z rss_mb=673 footprint_mb=211 available_mb=unavailable | before_prefill@2026-12-03T23:09:24Z rss_mb=674 footprint_mb=211 available_mb=unavailable | after_prefill@2026-12-03T23:09:28Z rss_mb=650 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T23:09:28Z rss_mb=650 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T23:09:30Z rss_mb=674 footprint_mb=212 available_mb=unavailable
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
{"timeText":"в 09:00","repeatText":"Каждые 3 дня"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=ABEE44B8-8EC7-4167-98E7-ABAF2569ACD3 status=success started=2026-12-03T23:09:30Z finished=2026-12-03T23:09:38Z
json_attempt_id=ABEE44B8-8EC7-4167-98E7-ABAF2569ACD3 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7314.5 ms
load=0.0 ms prefill=3856.2 ms
first_token=3926.3 ms generation=3414.9 ms total_runtime=7284.4 ms
json_decode=0.2 ms validation=19.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=254 output_tokens=22
resident_mb=674 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:30Z rss_mb=674 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T23:09:30Z rss_mb=674 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T23:09:30Z rss_mb=674 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T23:09:34Z rss_mb=649 footprint_mb=209 available_mb=unavailable | generation_0@2026-12-03T23:09:34Z rss_mb=649 footprint_mb=209 available_mb=unavailable | after_generation@2026-12-03T23:09:38Z rss_mb=672 footprint_mb=212 available_mb=unavailable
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
attempt_id=FA65D9E2-4DD9-4BC9-9D6E-AF645D164B36 status=success started=2026-12-03T23:09:38Z finished=2026-12-03T23:09:45Z
json_attempt_id=FA65D9E2-4DD9-4BC9-9D6E-AF645D164B36 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7197.9 ms
load=0.0 ms prefill=3966.6 ms
first_token=4036.7 ms generation=3181.5 ms total_runtime=7160.8 ms
json_decode=0.2 ms validation=26.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=254 output_tokens=22
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:38Z rss_mb=672 footprint_mb=212 available_mb=unavailable | after_context_ready@2026-12-03T23:09:38Z rss_mb=672 footprint_mb=212 available_mb=unavailable | before_prefill@2026-12-03T23:09:38Z rss_mb=673 footprint_mb=212 available_mb=unavailable | after_prefill@2026-12-03T23:09:42Z rss_mb=647 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T23:09:42Z rss_mb=647 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T23:09:45Z rss_mb=673 footprint_mb=213 available_mb=unavailable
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
attempt_id=BCF45EA8-92AB-4E1D-B62E-1D06F8CE523D status=success started=2026-12-03T23:09:45Z finished=2026-12-03T23:09:50Z
json_attempt_id=BCF45EA8-92AB-4E1D-B62E-1D06F8CE523D json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5469.1 ms
load=0.0 ms prefill=3805.6 ms
first_token=3879.5 ms generation=1612.2 ms total_runtime=5441.2 ms
json_decode=0.2 ms validation=17.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=11
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:45Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:09:45Z rss_mb=673 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:09:45Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:09:49Z rss_mb=661 footprint_mb=210 available_mb=unavailable | generation_0@2026-12-03T23:09:49Z rss_mb=661 footprint_mb=210 available_mb=unavailable | after_generation@2026-12-03T23:09:50Z rss_mb=673 footprint_mb=213 available_mb=unavailable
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
{"repeatText":"Каждые 2 часа"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8F35F86A-A52A-4E76-8EBA-15429DC60ABF status=success started=2026-12-03T23:09:50Z finished=2026-12-03T23:09:57Z
json_attempt_id=8F35F86A-A52A-4E76-8EBA-15429DC60ABF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=55 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6764.6 ms
load=0.0 ms prefill=4693.2 ms
first_token=4762.5 ms generation=2026.3 ms total_runtime=6730.7 ms
json_decode=0.2 ms validation=24.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=11
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:50Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:09:50Z rss_mb=673 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:09:50Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:09:55Z rss_mb=647 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T23:09:55Z rss_mb=647 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T23:09:57Z rss_mb=672 footprint_mb=213 available_mb=unavailable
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
{"repeatText":"Каждые 5 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=4112F875-205C-4D2F-BBEE-6991AAD33645 status=success started=2026-12-03T23:09:57Z finished=2026-12-03T23:10:04Z
json_attempt_id=4112F875-205C-4D2F-BBEE-6991AAD33645 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6472.3 ms
load=0.0 ms prefill=4328.3 ms
first_token=4388.1 ms generation=2102.4 ms total_runtime=6439.9 ms
json_decode=0.2 ms validation=22.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=11
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:09:57Z rss_mb=672 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:09:57Z rss_mb=672 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:09:57Z rss_mb=672 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:10:01Z rss_mb=663 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T23:10:01Z rss_mb=663 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T23:10:03Z rss_mb=673 footprint_mb=213 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 10 утра","preferenceText":"без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E3D9F42E-7FA9-45F9-B458-24AB3AF96FC0 status=success started=2026-12-03T23:10:04Z finished=2026-12-03T23:10:12Z
json_attempt_id=E3D9F42E-7FA9-45F9-B458-24AB3AF96FC0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8315.8 ms
load=0.0 ms prefill=4407.1 ms
first_token=4465.8 ms generation=3855.2 ms total_runtime=8272.5 ms
json_decode=0.2 ms validation=35.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=252 output_tokens=26
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:04Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:10:04Z rss_mb=673 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:10:04Z rss_mb=673 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:10:08Z rss_mb=663 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T23:10:08Z rss_mb=663 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T23:10:12Z rss_mb=673 footprint_mb=214 available_mb=unavailable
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
{"timeText":"В 20:00","preferenceText":"не добавляй в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=2EEDDA1E-DE3E-46B9-A6CD-5A826E88DE2F status=success started=2026-12-03T23:10:12Z finished=2026-12-03T23:10:21Z
json_attempt_id=2EEDDA1E-DE3E-46B9-A6CD-5A826E88DE2F json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=87 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9071.9 ms
load=0.0 ms prefill=3979.6 ms
first_token=4065.6 ms generation=4979.0 ms total_runtime=9020.0 ms
json_decode=1.0 ms validation=40.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=259 output_tokens=27
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:12Z rss_mb=673 footprint_mb=214 available_mb=unavailable | after_context_ready@2026-12-03T23:10:12Z rss_mb=673 footprint_mb=214 available_mb=unavailable | before_prefill@2026-12-03T23:10:12Z rss_mb=674 footprint_mb=214 available_mb=unavailable | after_prefill@2026-12-03T23:10:16Z rss_mb=664 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T23:10:16Z rss_mb=664 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T23:10:21Z rss_mb=633 footprint_mb=214 available_mb=unavailable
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
{"dateText":"Завтра","preferenceText":"без будильника"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=C3CA59BC-3820-444C-9FD1-D1CF9EEFD9F1 status=success started=2026-12-03T23:10:21Z finished=2026-12-03T23:10:29Z
json_attempt_id=C3CA59BC-3820-444C-9FD1-D1CF9EEFD9F1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=68 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7894.4 ms
load=0.0 ms prefill=4728.4 ms
first_token=4831.1 ms generation=3091.5 ms total_runtime=7860.1 ms
json_decode=0.2 ms validation=16.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=249 output_tokens=17
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:21Z rss_mb=634 footprint_mb=214 available_mb=unavailable | after_context_ready@2026-12-03T23:10:21Z rss_mb=634 footprint_mb=214 available_mb=unavailable | before_prefill@2026-12-03T23:10:21Z rss_mb=642 footprint_mb=214 available_mb=unavailable | after_prefill@2026-12-03T23:10:26Z rss_mb=655 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T23:10:26Z rss_mb=655 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T23:10:29Z rss_mb=673 footprint_mb=214 available_mb=unavailable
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
{"dateText":"3 декабря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=0F9BFBE6-EF62-41C2-912D-D988939C5AE4 status=success started=2026-12-03T23:10:29Z finished=2026-12-03T23:10:34Z
json_attempt_id=0F9BFBE6-EF62-41C2-912D-D988939C5AE4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=42 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=5232.0 ms
load=0.0 ms prefill=4148.1 ms
first_token=4240.1 ms generation=1044.7 ms total_runtime=5206.9 ms
json_decode=0.2 ms validation=15.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=242 output_tokens=7
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:29Z rss_mb=673 footprint_mb=214 available_mb=unavailable | after_context_ready@2026-12-03T23:10:29Z rss_mb=673 footprint_mb=214 available_mb=unavailable | before_prefill@2026-12-03T23:10:29Z rss_mb=673 footprint_mb=214 available_mb=unavailable | after_prefill@2026-12-03T23:10:33Z rss_mb=663 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T23:10:33Z rss_mb=663 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T23:10:34Z rss_mb=673 footprint_mb=215 available_mb=unavailable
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
attempt_id=42176D44-9C8E-4EB2-A0C2-AEB0DEE00B0E status=success started=2026-12-03T23:10:34Z finished=2026-12-03T23:10:44Z
json_attempt_id=42176D44-9C8E-4EB2-A0C2-AEB0DEE00B0E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=78 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9601.6 ms
load=0.0 ms prefill=4565.3 ms
first_token=4655.6 ms generation=4984.6 ms total_runtime=9562.1 ms
json_decode=0.3 ms validation=29.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=21
resident_mb=673 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:34Z rss_mb=673 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T23:10:34Z rss_mb=673 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T23:10:34Z rss_mb=673 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T23:10:39Z rss_mb=661 footprint_mb=212 available_mb=unavailable | generation_0@2026-12-03T23:10:39Z rss_mb=661 footprint_mb=212 available_mb=unavailable | after_generation@2026-12-03T23:10:44Z rss_mb=672 footprint_mb=215 available_mb=unavailable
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
{"dateText":"30 февраля"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=9658587E-2F45-41B0-A692-6F7405A44DC4 status=failed started=2026-12-03T23:10:44Z finished=2026-12-03T23:10:51Z
json_attempt_id=9658587E-2F45-41B0-A692-6F7405A44DC4 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6896.5 ms
load=0.0 ms prefill=5386.9 ms
first_token=5475.0 ms generation=1465.6 ms total_runtime=6877.1 ms
json_decode=0.2 ms validation=6.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=243 output_tokens=8
resident_mb=672 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:44Z rss_mb=672 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T23:10:44Z rss_mb=672 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T23:10:44Z rss_mb=673 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T23:10:49Z rss_mb=648 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T23:10:49Z rss_mb=648 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T23:10:51Z rss_mb=671 footprint_mb=215 available_mb=unavailable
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
attempt_id=69F517EE-8B9E-4879-919F-6058FD300BBD status=failed started=2026-12-03T23:10:51Z finished=2026-12-03T23:10:57Z
json_attempt_id=69F517EE-8B9E-4879-919F-6058FD300BBD json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=60 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6595.3 ms
load=0.0 ms prefill=4425.6 ms
first_token=4539.0 ms generation=2110.4 ms total_runtime=6573.8 ms
json_decode=1.0 ms validation=11.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=248 output_tokens=10
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:51Z rss_mb=671 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T23:10:51Z rss_mb=671 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T23:10:51Z rss_mb=672 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T23:10:55Z rss_mb=621 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T23:10:55Z rss_mb=621 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T23:10:57Z rss_mb=660 footprint_mb=215 available_mb=unavailable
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
{"repeatText":"Каждые 0 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=A58ADE96-1D9A-4803-8A13-96B76EC771D8 status=failed started=2026-12-03T23:10:57Z finished=2026-12-03T23:11:04Z
json_attempt_id=A58ADE96-1D9A-4803-8A13-96B76EC771D8 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6603.9 ms
load=0.0 ms prefill=4587.6 ms
first_token=4686.2 ms generation=1956.8 ms total_runtime=6589.6 ms
json_decode=0.2 ms validation=6.2 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=11
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:10:57Z rss_mb=661 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T23:10:57Z rss_mb=661 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T23:10:57Z rss_mb=670 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T23:11:02Z rss_mb=660 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T23:11:02Z rss_mb=660 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T23:11:04Z rss_mb=671 footprint_mb=215 available_mb=unavailable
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
{"timeText":"в 10 утра","repeatText":"Каждый второй понедельник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3DB647F5-3A3C-4749-BC86-3C272B6CDE67 status=failed started=2026-12-03T23:11:04Z finished=2026-12-03T23:11:12Z
json_attempt_id=3DB647F5-3A3C-4749-BC86-3C272B6CDE67 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=93 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8176.9 ms
load=0.0 ms prefill=4440.5 ms
first_token=4512.0 ms generation=3697.4 ms total_runtime=8158.1 ms
json_decode=0.2 ms validation=5.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=19
resident_mb=677 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:04Z rss_mb=671 footprint_mb=215 available_mb=unavailable | after_context_ready@2026-12-03T23:11:04Z rss_mb=671 footprint_mb=215 available_mb=unavailable | before_prefill@2026-12-03T23:11:04Z rss_mb=671 footprint_mb=215 available_mb=unavailable | after_prefill@2026-12-03T23:11:08Z rss_mb=661 footprint_mb=213 available_mb=unavailable | generation_0@2026-12-03T23:11:08Z rss_mb=661 footprint_mb=213 available_mb=unavailable | after_generation@2026-12-03T23:11:12Z rss_mb=677 footprint_mb=214 available_mb=unavailable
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
attempt_id=7B6F2078-F1D2-4265-87F6-FFEC9D559E9C status=failed started=2026-12-03T23:11:12Z finished=2026-12-03T23:11:19Z
json_attempt_id=7B6F2078-F1D2-4265-87F6-FFEC9D559E9C json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=59 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7480.9 ms
load=0.0 ms prefill=3818.8 ms
first_token=3888.2 ms generation=3638.3 ms total_runtime=7467.5 ms
json_decode=0.2 ms validation=5.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=256 output_tokens=21
resident_mb=676 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:12Z rss_mb=676 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:11:12Z rss_mb=676 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:11:12Z rss_mb=676 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:11:16Z rss_mb=648 footprint_mb=211 available_mb=unavailable | generation_0@2026-12-03T23:11:16Z rss_mb=648 footprint_mb=211 available_mb=unavailable | after_generation@2026-12-03T23:11:19Z rss_mb=670 footprint_mb=214 available_mb=unavailable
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
{"dateText":"Сегодня","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=53D5A76A-5C4B-4F14-8998-5AD12D4F997D status=failed started=2026-12-03T23:11:19Z finished=2026-12-03T23:11:33Z
json_attempt_id=53D5A76A-5C4B-4F14-8998-5AD12D4F997D json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=51 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=13897.9 ms
load=0.0 ms prefill=10142.8 ms
first_token=10374.8 ms generation=3676.7 ms total_runtime=13855.9 ms
json_decode=3.1 ms validation=27.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=16
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:19Z rss_mb=670 footprint_mb=213 available_mb=unavailable | after_context_ready@2026-12-03T23:11:19Z rss_mb=670 footprint_mb=213 available_mb=unavailable | before_prefill@2026-12-03T23:11:20Z rss_mb=670 footprint_mb=213 available_mb=unavailable | after_prefill@2026-12-03T23:11:30Z rss_mb=590 footprint_mb=214 available_mb=unavailable | generation_0@2026-12-03T23:11:30Z rss_mb=590 footprint_mb=214 available_mb=unavailable | after_generation@2026-12-03T23:11:33Z rss_mb=658 footprint_mb=217 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 25:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=103A4B4C-04B9-4F4A-BBA7-FEEC44F9D6AD status=failed started=2026-12-03T23:11:33Z finished=2026-12-03T23:11:43Z
json_attempt_id=103A4B4C-04B9-4F4A-BBA7-FEEC44F9D6AD json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=43 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9392.3 ms
load=0.0 ms prefill=5226.8 ms
first_token=5356.8 ms generation=4097.2 ms total_runtime=9371.2 ms
json_decode=0.2 ms validation=6.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=19
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:33Z rss_mb=659 footprint_mb=216 available_mb=unavailable | after_context_ready@2026-12-03T23:11:33Z rss_mb=659 footprint_mb=216 available_mb=unavailable | before_prefill@2026-12-03T23:11:33Z rss_mb=668 footprint_mb=216 available_mb=unavailable | after_prefill@2026-12-03T23:11:39Z rss_mb=642 footprint_mb=214 available_mb=unavailable | generation_0@2026-12-03T23:11:39Z rss_mb=642 footprint_mb=214 available_mb=unavailable | after_generation@2026-12-03T23:11:43Z rss_mb=670 footprint_mb=217 available_mb=unavailable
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
{"dateText":"завтра в 12:00 через 45 минут","timeText":"в 12:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=50B3615D-2F49-42DD-9434-F44448524CD8 status=failed started=2026-12-03T23:11:43Z finished=2026-12-03T23:11:56Z
json_attempt_id=50B3615D-2F49-42DD-9434-F44448524CD8 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=89 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=13161.1 ms
load=0.0 ms prefill=5526.0 ms
first_token=5603.3 ms generation=7554.6 ms total_runtime=13140.0 ms
json_decode=0.9 ms validation=8.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=261 output_tokens=31
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:43Z rss_mb=670 footprint_mb=217 available_mb=unavailable | after_context_ready@2026-12-03T23:11:43Z rss_mb=670 footprint_mb=217 available_mb=unavailable | before_prefill@2026-12-03T23:11:43Z rss_mb=670 footprint_mb=217 available_mb=unavailable | after_prefill@2026-12-03T23:11:48Z rss_mb=668 footprint_mb=214 available_mb=unavailable | generation_0@2026-12-03T23:11:48Z rss_mb=668 footprint_mb=214 available_mb=unavailable | after_generation@2026-12-03T23:11:56Z rss_mb=658 footprint_mb=217 available_mb=unavailable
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
{"dateText":"30 ноября"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=51A72602-9EF1-4081-95DB-91CB796E6E22 status=failed started=2026-12-03T23:11:56Z finished=2026-12-03T23:12:02Z
json_attempt_id=51A72602-9EF1-4081-95DB-91CB796E6E22 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=41 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6517.5 ms
load=0.0 ms prefill=5170.1 ms
first_token=5287.0 ms generation=1285.2 ms total_runtime=6501.8 ms
json_decode=0.2 ms validation=7.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=243 output_tokens=8
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:11:56Z rss_mb=659 footprint_mb=217 available_mb=unavailable | after_context_ready@2026-12-03T23:11:56Z rss_mb=659 footprint_mb=217 available_mb=unavailable | before_prefill@2026-12-03T23:11:56Z rss_mb=667 footprint_mb=217 available_mb=unavailable | after_prefill@2026-12-03T23:12:01Z rss_mb=645 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T23:12:01Z rss_mb=645 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T23:12:02Z rss_mb=670 footprint_mb=217 available_mb=unavailable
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
{"dateText":"14 марта 2027 года","timeText":"в 02:30"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=FDDFCA50-7154-48B4-A2D0-6D415C3771FF status=failed started=2026-12-03T23:12:03Z finished=2026-12-03T23:12:13Z
json_attempt_id=FDDFCA50-7154-48B4-A2D0-6D415C3771FF json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=10167.6 ms
load=0.0 ms prefill=4231.8 ms
first_token=4330.5 ms generation=5819.3 ms total_runtime=10142.0 ms
json_decode=1.4 ms validation=14.7 ms
system_tokens=180 fixed_prompt_tokens=238 text_budget_tokens=1298 input_limit=1536
input_tokens=257 output_tokens=25
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:03Z rss_mb=670 footprint_mb=217 available_mb=unavailable | after_context_ready@2026-12-03T23:12:03Z rss_mb=670 footprint_mb=217 available_mb=unavailable | before_prefill@2026-12-03T23:12:03Z rss_mb=670 footprint_mb=217 available_mb=unavailable | after_prefill@2026-12-03T23:12:07Z rss_mb=660 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T23:12:07Z rss_mb=660 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T23:12:13Z rss_mb=651 footprint_mb=217 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 18:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=36C89F38-7E74-47D7-83EA-10D6825CC6F0 status=success started=2026-12-03T23:12:13Z finished=2026-12-03T23:12:23Z
json_attempt_id=36C89F38-7E74-47D7-83EA-10D6825CC6F0 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=109 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=10498.4 ms
load=0.0 ms prefill=5901.2 ms
first_token=6216.2 ms generation=4290.4 ms total_runtime=10443.5 ms
json_decode=0.3 ms validation=43.8 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=261 output_tokens=19
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:13Z rss_mb=653 footprint_mb=217 available_mb=unavailable | after_context_ready@2026-12-03T23:12:13Z rss_mb=653 footprint_mb=217 available_mb=unavailable | before_prefill@2026-12-03T23:12:13Z rss_mb=650 footprint_mb=217 available_mb=unavailable | after_prefill@2026-12-03T23:12:19Z rss_mb=638 footprint_mb=215 available_mb=unavailable | generation_0@2026-12-03T23:12:19Z rss_mb=638 footprint_mb=215 available_mb=unavailable | after_generation@2026-12-03T23:12:23Z rss_mb=670 footprint_mb=218 available_mb=unavailable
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
{"dateText":"завтра","timeText":"в 10 утра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=46534287-6D43-4773-9224-C02F582108EF status=success started=2026-12-03T23:12:23Z finished=2026-12-03T23:12:32Z
json_attempt_id=46534287-6D43-4773-9224-C02F582108EF json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=53 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9053.0 ms
load=0.0 ms prefill=5272.1 ms
first_token=5358.2 ms generation=3734.7 ms total_runtime=9017.9 ms
json_decode=0.2 ms validation=20.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=17
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:23Z rss_mb=670 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T23:12:23Z rss_mb=670 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T23:12:23Z rss_mb=670 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T23:12:28Z rss_mb=660 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T23:12:28Z rss_mb=660 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T23:12:32Z rss_mb=669 footprint_mb=218 available_mb=unavailable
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
   }
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=DAFB77F5-0ACE-4A78-B6E5-6F6E857FBCA1 status=success started=2026-12-03T23:12:32Z finished=2026-12-03T23:12:40Z
json_attempt_id=DAFB77F5-0ACE-4A78-B6E5-6F6E857FBCA1 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=47 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7382.4 ms
load=0.0 ms prefill=5297.3 ms
first_token=6012.2 ms generation=1489.3 ms total_runtime=7336.8 ms
json_decode=0.5 ms validation=30.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=246 output_tokens=6
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:32Z rss_mb=669 footprint_mb=218 available_mb=unavailable | after_context_ready@2026-12-03T23:12:32Z rss_mb=669 footprint_mb=218 available_mb=unavailable | before_prefill@2026-12-03T23:12:33Z rss_mb=669 footprint_mb=218 available_mb=unavailable | after_prefill@2026-12-03T23:12:38Z rss_mb=598 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T23:12:38Z rss_mb=598 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T23:12:40Z rss_mb=660 footprint_mb=219 available_mb=unavailable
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
{"dateText":"12 января 2027 года","preferenceText":"добавь в календарь"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=298066A9-5112-4D7E-90EE-E57D16A2DC13 status=success started=2026-12-03T23:12:40Z finished=2026-12-03T23:12:51Z
json_attempt_id=298066A9-5112-4D7E-90EE-E57D16A2DC13 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=101 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=11363.0 ms
load=0.0 ms prefill=5014.2 ms
first_token=5152.4 ms generation=6232.5 ms total_runtime=11316.0 ms
json_decode=0.4 ms validation=38.1 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=261 output_tokens=29
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:40Z rss_mb=661 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T23:12:40Z rss_mb=661 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T23:12:40Z rss_mb=670 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T23:12:45Z rss_mb=660 footprint_mb=216 available_mb=unavailable | generation_0@2026-12-03T23:12:45Z rss_mb=660 footprint_mb=216 available_mb=unavailable | after_generation@2026-12-03T23:12:51Z rss_mb=670 footprint_mb=219 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 16:25","preferenceText":"без будильника и без календаря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=BFAB0062-C563-44E3-8AB9-8901F584CBB9 status=success started=2026-12-03T23:12:51Z finished=2026-12-03T23:13:06Z
json_attempt_id=BFAB0062-C563-44E3-8AB9-8901F584CBB9 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=110 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=14613.6 ms
load=0.0 ms prefill=6521.5 ms
first_token=6722.3 ms generation=7960.0 ms total_runtime=14537.1 ms
json_decode=1.1 ms validation=62.4 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=263 output_tokens=34
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:12:51Z rss_mb=670 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T23:12:51Z rss_mb=670 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T23:12:51Z rss_mb=670 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T23:12:58Z rss_mb=597 footprint_mb=217 available_mb=unavailable | generation_0@2026-12-03T23:12:58Z rss_mb=597 footprint_mb=217 available_mb=unavailable | after_generation@2026-12-03T23:13:06Z rss_mb=660 footprint_mb=219 available_mb=unavailable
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
{"timeText":"В 07:40"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3A644DA7-85AF-435A-8D83-5A6EB713321C status=success started=2026-12-03T23:13:06Z finished=2026-12-03T23:13:13Z
json_attempt_id=3A644DA7-85AF-435A-8D83-5A6EB713321C json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=54 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7420.9 ms
load=0.0 ms prefill=4761.8 ms
first_token=4872.4 ms generation=2570.3 ms total_runtime=7386.1 ms
json_decode=0.3 ms validation=23.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=12
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:06Z rss_mb=661 footprint_mb=219 available_mb=unavailable | after_context_ready@2026-12-03T23:13:06Z rss_mb=661 footprint_mb=219 available_mb=unavailable | before_prefill@2026-12-03T23:13:06Z rss_mb=670 footprint_mb=219 available_mb=unavailable | after_prefill@2026-12-03T23:13:10Z rss_mb=645 footprint_mb=217 available_mb=unavailable | generation_0@2026-12-03T23:13:10Z rss_mb=645 footprint_mb=217 available_mb=unavailable | after_generation@2026-12-03T23:13:13Z rss_mb=669 footprint_mb=220 available_mb=unavailable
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
{"dateText":"Через 95 минут"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=031DF1BE-02B2-453F-B7E4-A829CD19F403 status=success started=2026-12-03T23:13:13Z finished=2026-12-03T23:13:19Z
json_attempt_id=031DF1BE-02B2-453F-B7E4-A829CD19F403 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=50 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=6162.7 ms
load=0.0 ms prefill=4355.9 ms
first_token=4434.5 ms generation=1756.2 ms total_runtime=6132.8 ms
json_decode=0.2 ms validation=18.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=11
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:13Z rss_mb=670 footprint_mb=220 available_mb=unavailable | after_context_ready@2026-12-03T23:13:13Z rss_mb=670 footprint_mb=220 available_mb=unavailable | before_prefill@2026-12-03T23:13:13Z rss_mb=670 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T23:13:17Z rss_mb=646 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T23:13:17Z rss_mb=646 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T23:13:19Z rss_mb=671 footprint_mb=220 available_mb=unavailable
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
attempt_id=66EF55C9-EF42-4D58-ACC3-2BD75EBE458E status=success started=2026-12-03T23:13:19Z finished=2026-12-03T23:13:39Z
json_attempt_id=66EF55C9-EF42-4D58-ACC3-2BD75EBE458E json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=84 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=19801.3 ms
load=0.0 ms prefill=4866.9 ms
first_token=4982.3 ms generation=14648.7 ms total_runtime=19613.3 ms
json_decode=45.7 ms validation=104.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=22
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:19Z rss_mb=671 footprint_mb=220 available_mb=unavailable | after_context_ready@2026-12-03T23:13:19Z rss_mb=671 footprint_mb=220 available_mb=unavailable | before_prefill@2026-12-03T23:13:19Z rss_mb=671 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T23:13:24Z rss_mb=641 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T23:13:24Z rss_mb=641 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T23:13:39Z rss_mb=619 footprint_mb=220 available_mb=unavailable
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
{"repeatText":"17 числа каждого месяца"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CD1DAAED-2893-4D36-B3AC-242D263157A4 status=success started=2026-12-03T23:13:39Z finished=2026-12-03T23:13:46Z
json_attempt_id=CD1DAAED-2893-4D36-B3AC-242D263157A4 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=90 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7294.5 ms
load=0.0 ms prefill=5179.2 ms
first_token=5332.4 ms generation=1970.9 ms total_runtime=7242.8 ms
json_decode=0.3 ms validation=30.0 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=247 output_tokens=10
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:39Z rss_mb=622 footprint_mb=220 available_mb=unavailable | after_context_ready@2026-12-03T23:13:39Z rss_mb=622 footprint_mb=220 available_mb=unavailable | before_prefill@2026-12-03T23:13:39Z rss_mb=631 footprint_mb=220 available_mb=unavailable | after_prefill@2026-12-03T23:13:44Z rss_mb=652 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T23:13:44Z rss_mb=652 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T23:13:46Z rss_mb=670 footprint_mb=220 available_mb=unavailable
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
{"repeatText":"Каждые 3 часа","preferenceText":"без календаря"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=91E0C334-FFDC-472F-A8C2-21726DE89CD6 status=success started=2026-12-03T23:13:46Z finished=2026-12-03T23:13:55Z
json_attempt_id=91E0C334-FFDC-472F-A8C2-21726DE89CD6 json_is_current=true
engine=Local LLM stage=success code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=81 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8677.9 ms
load=0.0 ms prefill=4627.2 ms
first_token=4711.5 ms generation=3959.3 ms total_runtime=8621.1 ms
json_decode=0.4 ms validation=41.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=254 output_tokens=21
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:46Z rss_mb=670 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T23:13:46Z rss_mb=670 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T23:13:46Z rss_mb=671 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T23:13:51Z rss_mb=661 footprint_mb=218 available_mb=unavailable | generation_0@2026-12-03T23:13:51Z rss_mb=661 footprint_mb=218 available_mb=unavailable | after_generation@2026-12-03T23:13:55Z rss_mb=671 footprint_mb=221 available_mb=unavailable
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
{"dateText":"31 апреля 2027 года"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=97D5C8E2-3D71-4FAC-A510-9A57DC8FCB71 status=failed started=2026-12-03T23:13:55Z finished=2026-12-03T23:14:03Z
json_attempt_id=97D5C8E2-3D71-4FAC-A510-9A57DC8FCB71 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8182.6 ms
load=0.0 ms prefill=4677.9 ms
first_token=4853.2 ms generation=3425.6 ms total_runtime=8159.6 ms
json_decode=0.8 ms validation=12.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=14
resident_mb=671 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:13:55Z rss_mb=671 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T23:13:55Z rss_mb=671 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T23:13:55Z rss_mb=672 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T23:14:00Z rss_mb=594 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T23:14:00Z rss_mb=594 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T23:14:03Z rss_mb=658 footprint_mb=221 available_mb=unavailable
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
{"dateText":"Послезавтра","timeText":"в 24:10"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3F76222A-ABE0-4651-8671-ECD53690E8C5 status=failed started=2026-12-03T23:14:03Z finished=2026-12-03T23:14:13Z
json_attempt_id=3F76222A-ABE0-4651-8671-ECD53690E8C5 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_invalid
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=65 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9613.6 ms
load=0.0 ms prefill=4795.1 ms
first_token=4926.0 ms generation=4751.7 ms total_runtime=9593.9 ms
json_decode=0.4 ms validation=9.9 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=253 output_tokens=21
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:03Z rss_mb=652 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T23:14:03Z rss_mb=652 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T23:14:03Z rss_mb=658 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T23:14:08Z rss_mb=648 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T23:14:08Z rss_mb=648 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T23:14:13Z rss_mb=670 footprint_mb=221 available_mb=unavailable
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
{"dateText":"Сегодня","timeText":"в 11:20"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=17233203-0779-4F49-96D2-CF83694DE5D0 status=failed started=2026-12-03T23:14:13Z finished=2026-12-03T23:14:22Z
json_attempt_id=17233203-0779-4F49-96D2-CF83694DE5D0 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=49 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=9217.6 ms
load=0.0 ms prefill=5225.9 ms
first_token=5515.4 ms generation=3907.6 ms total_runtime=9192.0 ms
json_decode=0.8 ms validation=12.7 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=250 output_tokens=18
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:13Z rss_mb=670 footprint_mb=221 available_mb=unavailable | after_context_ready@2026-12-03T23:14:13Z rss_mb=670 footprint_mb=221 available_mb=unavailable | before_prefill@2026-12-03T23:14:13Z rss_mb=670 footprint_mb=221 available_mb=unavailable | after_prefill@2026-12-03T23:14:18Z rss_mb=624 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T23:14:18Z rss_mb=624 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T23:14:22Z rss_mb=659 footprint_mb=222 available_mb=unavailable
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
{"dateText":"15 июня 2025 года"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=18A83610-7FDE-4526-87DA-9529996274B6 status=failed started=2026-12-03T23:14:22Z finished=2026-12-03T23:14:30Z
json_attempt_id=18A83610-7FDE-4526-87DA-9529996274B6 json_is_current=true
engine=Local LLM stage=semanticValidation code=date_past
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=8227.1 ms
load=0.0 ms prefill=5396.0 ms
first_token=5520.5 ms generation=2762.6 ms total_runtime=8208.1 ms
json_decode=0.2 ms validation=6.6 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=14
resident_mb=660 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:22Z rss_mb=660 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T23:14:22Z rss_mb=660 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T23:14:22Z rss_mb=669 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T23:14:28Z rss_mb=659 footprint_mb=219 available_mb=unavailable | generation_0@2026-12-03T23:14:28Z rss_mb=659 footprint_mb=219 available_mb=unavailable | after_generation@2026-12-03T23:14:30Z rss_mb=657 footprint_mb=222 available_mb=unavailable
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
{"dateText":"Завтра или послезавтра"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=23D62C19-6F9F-4066-9F3D-3CCDA19802BD status=failed started=2026-12-03T23:14:30Z finished=2026-12-03T23:14:38Z
json_attempt_id=23D62C19-6F9F-4066-9F3D-3CCDA19802BD json_is_current=true
engine=Local LLM stage=semanticValidation code=request_incomplete
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=92 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7321.7 ms
load=0.0 ms prefill=4512.6 ms
first_token=4627.3 ms generation=2718.7 ms total_runtime=7304.3 ms
json_decode=0.5 ms validation=6.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=251 output_tokens=13
resident_mb=657 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:30Z rss_mb=657 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T23:14:30Z rss_mb=657 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T23:14:30Z rss_mb=656 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T23:14:35Z rss_mb=651 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T23:14:35Z rss_mb=651 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T23:14:38Z rss_mb=629 footprint_mb=222 available_mb=unavailable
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
Error: ContractError(code: "parameters_conflict", detail: "Competing source conditions")

Differences: none

Original generation (before Swift normalization):
```json
{"dateText":"Через 20 минут завтра","timeText":"в 17:00"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=D36FFEC1-7ADC-490F-92E5-C2A05DCDFCA4 status=failed started=2026-12-03T23:14:38Z finished=2026-12-03T23:14:46Z
json_attempt_id=D36FFEC1-7ADC-490F-92E5-C2A05DCDFCA4 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=74 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=7860.8 ms
load=0.0 ms prefill=4289.1 ms
first_token=4381.6 ms generation=3515.0 ms total_runtime=7845.7 ms
json_decode=0.2 ms validation=6.3 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=256 output_tokens=23
resident_mb=669 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:38Z rss_mb=630 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T23:14:38Z rss_mb=630 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T23:14:38Z rss_mb=639 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T23:14:42Z rss_mb=656 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T23:14:42Z rss_mb=656 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T23:14:46Z rss_mb=669 footprint_mb=222 available_mb=unavailable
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
{"dateText":"Завтра","timeText":"в 15:10","preferenceText":"без будильника и включи будильник"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=5AF1DA42-81AC-4C96-BBB0-B6F87FFAFFF7 status=failed started=2026-12-03T23:14:46Z finished=2026-12-03T23:14:58Z
json_attempt_id=5AF1DA42-81AC-4C96-BBB0-B6F87FFAFFF7 json_is_current=true
engine=Local LLM stage=semanticValidation code=parameters_conflict
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=114 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=12656.3 ms
load=0.0 ms prefill=5162.2 ms
first_token=5279.3 ms generation=7348.6 ms total_runtime=12612.5 ms
json_decode=0.6 ms validation=34.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=260 output_tokens=34
resident_mb=670 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:46Z rss_mb=670 footprint_mb=222 available_mb=unavailable | after_context_ready@2026-12-03T23:14:46Z rss_mb=670 footprint_mb=222 available_mb=unavailable | before_prefill@2026-12-03T23:14:46Z rss_mb=670 footprint_mb=222 available_mb=unavailable | after_prefill@2026-12-03T23:14:51Z rss_mb=642 footprint_mb=220 available_mb=unavailable | generation_0@2026-12-03T23:14:51Z rss_mb=642 footprint_mb=220 available_mb=unavailable | after_generation@2026-12-03T23:14:58Z rss_mb=658 footprint_mb=223 available_mb=unavailable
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
{"timeText":"в 13:45","repeatText":"Каждую последнюю пятницу"}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=13DA1E63-53E8-4CB1-9097-B1EE6F4C9597 status=failed started=2026-12-03T23:14:58Z finished=2026-12-03T23:15:10Z
json_attempt_id=13DA1E63-53E8-4CB1-9097-B1EE6F4C9597 json_is_current=true
engine=Local LLM stage=semanticValidation code=recurrence_unsupported
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=95 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=spans-v5 grammar_profile=spans-v5 sampler=greedy
request_total=11677.8 ms
load=0.0 ms prefill=7867.7 ms
first_token=8034.1 ms generation=3656.9 ms total_runtime=11623.2 ms
json_decode=5.0 ms validation=12.5 ms
system_tokens=180 fixed_prompt_tokens=237 text_budget_tokens=1299 input_limit=1536
input_tokens=255 output_tokens=21
resident_mb=664 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T23:14:58Z rss_mb=657 footprint_mb=223 available_mb=unavailable | after_context_ready@2026-12-03T23:14:58Z rss_mb=658 footprint_mb=223 available_mb=unavailable | before_prefill@2026-12-03T23:14:58Z rss_mb=650 footprint_mb=223 available_mb=unavailable | after_prefill@2026-12-03T23:15:06Z rss_mb=592 footprint_mb=221 available_mb=unavailable | generation_0@2026-12-03T23:15:06Z rss_mb=592 footprint_mb=221 available_mb=unavailable | after_generation@2026-12-03T23:15:10Z rss_mb=664 footprint_mb=222 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
