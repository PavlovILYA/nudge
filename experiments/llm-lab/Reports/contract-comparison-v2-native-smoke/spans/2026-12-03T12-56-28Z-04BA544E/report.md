# LLM Lab 2026-12-03T12-56-28Z-04BA544E

Contract: spans-v2. Fixed contexts; exact final draft comparison.

Correct: 0/8 (0.0%). Safe rejections count only for rejection oracles with matching semantic error codes.

| Classification | Count |
|---|---:|
| PASS | 0 |
| SAFE_REJECTION | 0 |
| FALSE_REJECTION | 8 |
| WRONG_ACCEPTANCE | 0 |
| UNEXPECTED_SUCCESS | 0 |
| RUNTIME_FAILURE | 0 |

Native measured attempts (including failures): 8/8. Runtime mean: 17956.3 ms; median: 18164.2 ms; p95 (nearest rank): 20890.8 ms. These CPU measurements are not iPhone Metal benchmarks. Failed/omitted metrics are not zero.

## Categories

| Category | Correct | Total |
|---|---:|---:|
| preferences | 0 | 1 |
| relative | 0 | 1 |
| repeat | 0 | 1 |
| speech_spacing | 0 | 1 |
| undated | 0 | 1 |
| weekly | 0 | 2 |
| word_order | 0 | 1 |

## Cases

| Case | Classification |
|---|---|
| undated_shop | FALSE_REJECTION |
| tomorrow_milk_late_clock | FALSE_REJECTION |
| speech_spaced_noon | FALSE_REJECTION |
| weekly_sunday_noon | FALSE_REJECTION |
| weekly_multiple | FALSE_REJECTION |
| tomorrow_alarm_off | FALSE_REJECTION |
| relative_45 | FALSE_REJECTION |
| every_five_minutes | FALSE_REJECTION |

## undated_shop: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 10 утра")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Сходить в магазин",
 "timeText": "в 10 утра",
 "repeatText": "",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=8B24A6B8-E3E4-4487-91F3-D8DDCF2EC1B3 status=failed started=2026-12-03T12:56:28Z finished=2026-12-03T12:56:44Z
json_attempt_id=8B24A6B8-E3E4-4487-91F3-D8DDCF2EC1B3 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=32 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=15995.0 ms
load=739.4 ms prefill=5065.6 ms
first_token=6214.3 ms generation=9909.8 ms total_runtime=15981.9 ms
json_decode=0.5 ms validation=3.3 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=304 output_tokens=47
resident_mb=741 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=true recovery=none
memory_samples=before_load@2026-12-03T12:56:28Z rss_mb=11 footprint_mb=7 available_mb=unavailable | after_weights_load@2026-12-03T12:56:29Z rss_mb=675 footprint_mb=96 available_mb=unavailable | after_context_ready@2026-12-03T12:56:29Z rss_mb=721 footprint_mb=141 available_mb=unavailable | before_prefill@2026-12-03T12:56:29Z rss_mb=721 footprint_mb=141 available_mb=unavailable | after_prefill@2026-12-03T12:56:34Z rss_mb=726 footprint_mb=179 available_mb=unavailable | generation_0@2026-12-03T12:56:34Z rss_mb=726 footprint_mb=179 available_mb=unavailable | after_generation@2026-12-03T12:56:44Z rss_mb=741 footprint_mb=196 available_mb=unavailable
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
Error: ContractError(code: "span_ungrounded", detail: "Empty span")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Напомни мне завтра купить молока в 10 утра",
 "timeText": "в 10 утра",
 "repeatText": "",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=7F94CF4F-4307-468D-9A80-54456E0475A6 status=failed started=2026-12-03T12:56:44Z finished=2026-12-03T12:57:01Z
json_attempt_id=7F94CF4F-4307-468D-9A80-54456E0475A6 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=75 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=16934.2 ms
load=0.0 ms prefill=4861.5 ms
first_token=4950.7 ms generation=12056.6 ms total_runtime=16928.1 ms
json_decode=0.3 ms validation=4.2 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=312 output_tokens=55
resident_mb=743 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:56:44Z rss_mb=740 footprint_mb=195 available_mb=unavailable | after_context_ready@2026-12-03T12:56:44Z rss_mb=740 footprint_mb=195 available_mb=unavailable | before_prefill@2026-12-03T12:56:44Z rss_mb=741 footprint_mb=195 available_mb=unavailable | after_prefill@2026-12-03T12:56:49Z rss_mb=714 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:56:49Z rss_mb=714 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:57:01Z rss_mb=743 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## speech_spaced_noon: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Empty span")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Напомни завтра в 12:00 позвонить Кире",
 "timeText": "в 12:00",
 "repeatText": "",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=3F4A1847-7FA2-4613-A3FE-DA6B88B04375 status=failed started=2026-12-03T12:57:01Z finished=2026-12-03T12:57:20Z
json_attempt_id=3F4A1847-7FA2-4613-A3FE-DA6B88B04375 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=66 retry_of=none retry_count=0
reason=none
normalizations=transcript_clock_spacing_normalized
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=18884.6 ms
load=0.0 ms prefill=4816.8 ms
first_token=4895.4 ms generation=14051.7 ms total_runtime=18879.9 ms
json_decode=0.3 ms validation=2.2 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=318 output_tokens=63
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:57:01Z rss_mb=742 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T12:57:01Z rss_mb=742 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T12:57:01Z rss_mb=742 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T12:57:06Z rss_mb=722 footprint_mb=195 available_mb=unavailable | generation_0@2026-12-03T12:57:06Z rss_mb=722 footprint_mb=195 available_mb=unavailable | after_generation@2026-12-03T12:57:20Z rss_mb=744 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_sunday_noon: FALSE_REJECTION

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
Error: ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Каждое воскресенье в 12:00 позвонить маме",
 "timeText": "в 12:00",
 "repeatText": "каждое воскресенье",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=1003DFFB-ABB5-4593-AEFC-7A8315F7975A status=failed started=2026-12-03T12:57:20Z finished=2026-12-03T12:57:40Z
json_attempt_id=1003DFFB-ABB5-4593-AEFC-7A8315F7975A json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=72 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=19689.6 ms
load=0.0 ms prefill=4861.9 ms
first_token=4939.0 ms generation=14808.3 ms total_runtime=19680.3 ms
json_decode=0.7 ms validation=5.7 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=317 output_tokens=67
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:57:20Z rss_mb=743 footprint_mb=196 available_mb=unavailable | after_context_ready@2026-12-03T12:57:20Z rss_mb=743 footprint_mb=196 available_mb=unavailable | before_prefill@2026-12-03T12:57:20Z rss_mb=743 footprint_mb=196 available_mb=unavailable | after_prefill@2026-12-03T12:57:25Z rss_mb=723 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T12:57:25Z rss_mb=723 footprint_mb=196 available_mb=unavailable | generation_64@2026-12-03T12:57:39Z rss_mb=730 footprint_mb=200 available_mb=unavailable | after_generation@2026-12-03T12:57:40Z rss_mb=744 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## weekly_multiple: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Каждый понедельник и пятницу в 09:00 заниматься спортом",
 "timeText": "в 09:00",
 "repeatText": "каждый понедельник и пятницу",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=E9C7DA70-677C-4015-92EF-25F4CCBD122D status=failed started=2026-12-03T12:57:40Z finished=2026-12-03T12:57:59Z
json_attempt_id=E9C7DA70-677C-4015-92EF-25F4CCBD122D json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=98 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=19480.1 ms
load=0.0 ms prefill=4623.5 ms
first_token=4712.9 ms generation=14837.2 ms total_runtime=19472.8 ms
json_decode=0.5 ms validation=4.9 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=315 output_tokens=67
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:57:40Z rss_mb=742 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T12:57:40Z rss_mb=742 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T12:57:40Z rss_mb=742 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:57:44Z rss_mb=712 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T12:57:44Z rss_mb=712 footprint_mb=196 available_mb=unavailable | generation_64@2026-12-03T12:57:59Z rss_mb=730 footprint_mb=203 available_mb=unavailable | after_generation@2026-12-03T12:57:59Z rss_mb=744 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## tomorrow_alarm_off: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Empty span")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "купить хлеб",
 "timeText": "в 10 утра",
 "repeatText": "",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=B3C04DF0-7445-4D12-B0C4-4D37437A4066 status=failed started=2026-12-03T12:57:59Z finished=2026-12-03T12:58:14Z
json_attempt_id=B3C04DF0-7445-4D12-B0C4-4D37437A4066 json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=77 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=14372.1 ms
load=0.0 ms prefill=4558.0 ms
first_token=4650.6 ms generation=9789.7 ms total_runtime=14367.7 ms
json_decode=0.4 ms validation=2.3 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=314 output_tokens=46
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:57:59Z rss_mb=742 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T12:57:59Z rss_mb=742 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T12:57:59Z rss_mb=742 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:58:04Z rss_mb=715 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T12:58:04Z rss_mb=715 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T12:58:14Z rss_mb=744 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```

## relative_45: FALSE_REJECTION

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
null
```
Error: ContractError(code: "span_ungrounded", detail: "Empty span")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Через 45 минут проверить духовку",
 "timeText": "Через 45 минут проверить духовку",
 "repeatText": "",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=F869AA54-9E19-4AEA-BCDC-CDC27896A97F status=failed started=2026-12-03T12:58:14Z finished=2026-12-03T12:58:31Z
json_attempt_id=F869AA54-9E19-4AEA-BCDC-CDC27896A97F json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=58 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=17452.4 ms
load=0.0 ms prefill=5069.5 ms
first_token=5165.8 ms generation=12358.2 ms total_runtime=17448.5 ms
json_decode=0.3 ms validation=2.1 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=309 output_tokens=56
resident_mb=744 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:58:14Z rss_mb=743 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T12:58:14Z rss_mb=743 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T12:58:14Z rss_mb=743 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:58:19Z rss_mb=711 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T12:58:19Z rss_mb=711 footprint_mb=196 available_mb=unavailable | after_generation@2026-12-03T12:58:31Z rss_mb=744 footprint_mb=198 available_mb=unavailable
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
Error: ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 2026-12-01T09:00:00Z")

Differences: Expected draft; rejected with span_ungrounded

Original generation (before Swift normalization):
```json
{
 "actionText": "Каждые 5 минут проверять прибор",
 "timeText": "в 2026-12-01T09:00:00Z",
 "repeatText": "каждый понедельник и пятницу",
 "preferenceText": "без будильника"
}
```
Diagnostics:
```text
Nudge local interpretation diagnostics version=unknown.unknown
attempt_id=CDD8EE23-5059-4646-857A-02FEA11EDAFE status=failed started=2026-12-03T12:58:31Z finished=2026-12-03T12:58:52Z
json_attempt_id=CDD8EE23-5059-4646-857A-02FEA11EDAFE json_is_current=true
engine=Local LLM stage=modelLoading code=ok
cancellation_reason=none cancel_requested=none
trigger=unspecified source_bytes=57 retry_of=none retry_count=0
reason=none
normalizations=
runtime=llama.cpp-b12894 model=Qwen3.5-0.8B-Q4_K_M
prompt=derived-time-v4-zero-weekdays grammar_profile=unavailable sampler=greedy
request_total=20895.0 ms
load=0.0 ms prefill=4710.8 ms
first_token=4797.8 ms generation=16161.4 ms total_runtime=20890.8 ms
json_decode=0.3 ms validation=2.0 ms
system_tokens=242 fixed_prompt_tokens=299 text_budget_tokens=1237 input_limit=1536
input_tokens=309 output_tokens=76
resident_mb=745 termination=eog native_status=0
runtime_state=idle model_retained=true
model_cold=false recovery=none
memory_samples=before_load@2026-12-03T12:58:31Z rss_mb=743 footprint_mb=197 available_mb=unavailable | after_context_ready@2026-12-03T12:58:31Z rss_mb=743 footprint_mb=197 available_mb=unavailable | before_prefill@2026-12-03T12:58:31Z rss_mb=743 footprint_mb=197 available_mb=unavailable | after_prefill@2026-12-03T12:58:36Z rss_mb=723 footprint_mb=196 available_mb=unavailable | generation_0@2026-12-03T12:58:36Z rss_mb=723 footprint_mb=196 available_mb=unavailable | generation_64@2026-12-03T12:58:49Z rss_mb=745 footprint_mb=199 available_mb=unavailable | after_generation@2026-12-03T12:58:52Z rss_mb=745 footprint_mb=198 available_mb=unavailable
warning_count=0 warnings= metal_allocated_bytes=unavailable
source_text=hidden; explicit action required
last_generated_json=hidden; explicit action required
```
