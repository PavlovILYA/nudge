# Nudge contract comparison

Mode: native

Serial contract blocks, fresh process/cold first load per block; warm model reuse within block; fixed order flat/typed/spans. Compilation excluded. No retries. CPU is not an iPhone benchmark.

| Metric | flat-0.6.0.6 | typed-v2 | typed-v3 | spans-v2 | spans-v3 |
|---|---:|---:|---:|---:|---:|
| attempts | 8 | 8 | 8 | 8 | 8 |
| nativeCalls | 8 | 8 | 8 | 8 | 8 |
| attemptedRuntimeCalls | 8 | 8 | 8 | 8 | 8 |
| nativeGenerationCalls | 8 | 8 | 8 | 8 | 8 |
| completedNativeGenerations | 8 | 8 | 8 | 8 | 8 |
| successfulNativeCalls | 8 | 0 | 2 | 0 | 6 |
| acceptedNativeCalls | 8 | 0 | 8 | 0 | 6 |
| rejectedNativeCalls | 0 | 8 | 0 | 8 | 2 |
| meanSuccessfulLatencyMS | 22187.407 | unavailable | 20242.188 | unavailable | 16434.773 |
| medianSuccessfulLatencyMS | 23618.608 | unavailable | 20242.188 | unavailable | 17119.230 |
| p95SuccessfulLatencyMS | 24889.798 | unavailable | 22698.578 | unavailable | 17689.765 |
| meanAcceptedLatencyMS | 22187.407 | unavailable | 21796.849 | unavailable | 16434.773 |
| medianAcceptedLatencyMS | 23618.608 | unavailable | 22559.352 | unavailable | 17119.230 |
| p95AcceptedLatencyMS | 24889.798 | unavailable | 28597.459 | unavailable | 17689.765 |
| meanRejectedLatencyMS | unavailable | 11189.279 | unavailable | 17956.254 | 15286.376 |
| medianRejectedLatencyMS | unavailable | 11263.007 | unavailable | 18164.176 | 15286.376 |
| p95RejectedLatencyMS | unavailable | 15146.695 | unavailable | 20890.846 | 17113.771 |
| meanPreparationMS | unavailable | unavailable | 10.553 | unavailable | 11.538 |
| PASS | 8 | 0 | 2 | 0 | 6 |
| SAFE_REJECTION | 0 | 0 | 0 | 0 | 0 |
| FALSE_REJECTION | 0 | 8 | 0 | 8 | 2 |
| WRONG_ACCEPTANCE | 0 | 0 | 6 | 0 | 0 |
| UNEXPECTED_SUCCESS | 0 | 0 | 0 | 0 | 0 |
| RUNTIME_FAILURE | 0 | 0 | 0 | 0 | 0 |
| jsonSyntaxRate | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| schemaRate | 1.000 | 1.000 | 1.000 | 1.000 | 1.000 |
| meanLatencyMS | 22187.407 | 11189.279 | 21796.849 | 17956.254 | 16147.674 |
| medianLatencyMS | 23618.608 | 11263.007 | 22559.352 | 18164.176 | 17024.354 |
| p95LatencyMS | 24889.798 | 15146.695 | 28597.459 | 20890.846 | 17689.765 |
| meanEndToEndMS | 22246.974 | 11197.817 | 21829.876 | 17966.583 | 16191.558 |
| meanLoadMS | 104.146 | 85.659 | 103.877 | 92.428 | 92.505 |
| meanPrefillMS | 13140.475 | 5021.632 | 10505.078 | 4820.939 | 8385.211 |
| meanGenerationMS | 8850.279 | 6030.613 | 11089.474 | 12996.608 | 7591.044 |
| meanFirstTokenMS | 13408.569 | 5232.194 | 10785.116 | 5040.824 | 8661.615 |
| meanSystemTokens | 758 | 254 | 556 | 242 | 439 |
| meanInputTokens | 828.250 | 324.250 | 626.250 | 312.250 | 509.250 |
| meanOutputTokens | 42.750 | 29.625 | 51.875 | 59.625 | 37.625 |
| meanResidentMB | 735.125 | 739.375 | 707.875 | 743.625 | 757.750 |
| meanSwiftMS | 27.829 | 2.121 | 12.424 | 3.716 | 15.077 |
| meanDecodeMS | 0.283 | 0.324 | 1.880 | 0.397 | 0.574 |
| meanResolveMS | unavailable | 1.797 | 10.491 | 3.319 | 14.490 |
| meanValidationMS | unavailable | unavailable | 0.053 | unavailable | 0.016 |
| normalizations | 3 | 1 | 1 | 1 | 1 |
| groundedButUnsupported | 0 | 0 | 0 | 0 | 0 |
| groundedButUnsupportedRate | unavailable | unavailable | unavailable | unavailable | 0.000 |

## Version transitions

```json
{
  "deltas": {
    "typed-v2 -> typed-v3": {
      "successfulNativeCalls": 2,
      "meanSuccessfulLatencyMS": null,
      "medianSuccessfulLatencyMS": null,
      "p95SuccessfulLatencyMS": null,
      "acceptedNativeCalls": 8,
      "meanAcceptedLatencyMS": null,
      "medianAcceptedLatencyMS": null,
      "p95AcceptedLatencyMS": null,
      "rejectedNativeCalls": -8,
      "meanRejectedLatencyMS": null,
      "medianRejectedLatencyMS": null,
      "p95RejectedLatencyMS": null,
      "nativeCalls": 0,
      "attemptedRuntimeCalls": 0,
      "nativeGenerationCalls": 0,
      "completedNativeGenerations": 0,
      "meanPreparationMS": null,
      "PASS": 2,
      "SAFE_REJECTION": 0,
      "FALSE_REJECTION": -8,
      "WRONG_ACCEPTANCE": 6,
      "UNEXPECTED_SUCCESS": 0,
      "RUNTIME_FAILURE": 0,
      "attempts": 0,
      "jsonSyntaxRate": 0.0,
      "schemaRate": 0.0,
      "meanLatencyMS": 10607.56986075,
      "medianLatencyMS": 11296.3448345,
      "p95LatencyMS": 13450.763965999999,
      "meanEndToEndMS": 10632.059013250002,
      "meanLoadMS": 18.218371375000004,
      "meanPrefillMS": 5483.446352999999,
      "meanGenerationMS": 5058.860427250001,
      "meanFirstTokenMS": 5552.92240875,
      "meanSystemTokens": 302,
      "meanInputTokens": 302.0,
      "meanOutputTokens": 22.25,
      "meanResidentMB": -31.5,
      "meanSwiftMS": 10.30307025,
      "meanDecodeMS": 1.556463875,
      "meanResolveMS": 8.694023375,
      "meanValidationMS": null,
      "normalizations": 0,
      "groundedSpans": 0,
      "groundedButUnsupported": 0,
      "groundedButUnsupportedRate": null,
      "modelErrorsCorrected": null,
      "swiftErrorsIntroduced": null,
      "oldErrorsFixed": [
        "tomorrow_alarm_off",
        "undated_shop"
      ],
      "newRegressions": [
        "every_five_minutes",
        "relative_45",
        "speech_spaced_noon",
        "tomorrow_milk_late_clock",
        "weekly_multiple",
        "weekly_sunday_noon"
      ],
      "oldErrorsFixedCount": 2,
      "newRegressionsCount": 6,
      "transitionPolicy": "Correct task/refusal is preferred; introducing unsafe acceptance is REGRESSED even from FALSE_REJECTION; otherwise equally unsuccessful outcomes are UNCHANGED. Raw outcomes/errors remain separate.",
      "pairedCases": 8,
      "populationWarning": "Deltas use identical matched IDs only; per-version summary retains all cases. Unmatched IDs are NOT_COMPARABLE."
    },
    "spans-v2 -> spans-v3": {
      "successfulNativeCalls": 6,
      "meanSuccessfulLatencyMS": null,
      "medianSuccessfulLatencyMS": null,
      "p95SuccessfulLatencyMS": null,
      "acceptedNativeCalls": 6,
      "meanAcceptedLatencyMS": null,
      "medianAcceptedLatencyMS": null,
      "p95AcceptedLatencyMS": null,
      "rejectedNativeCalls": -6,
      "meanRejectedLatencyMS": -2669.878038125,
      "medianRejectedLatencyMS": -2877.800202000002,
      "p95RejectedLatencyMS": -3777.0752350000002,
      "nativeCalls": 0,
      "attemptedRuntimeCalls": 0,
      "nativeGenerationCalls": 0,
      "completedNativeGenerations": 0,
      "meanPreparationMS": null,
      "PASS": 6,
      "SAFE_REJECTION": 0,
      "FALSE_REJECTION": -6,
      "WRONG_ACCEPTANCE": 0,
      "UNEXPECTED_SUCCESS": 0,
      "RUNTIME_FAILURE": 0,
      "attempts": 0,
      "jsonSyntaxRate": 0.0,
      "schemaRate": 0.0,
      "meanLatencyMS": -1808.5801702499994,
      "medianLatencyMS": -1139.8222160000005,
      "p95LatencyMS": -3201.080646000002,
      "meanEndToEndMS": -1775.0248451250009,
      "meanLoadMS": 0.07698962499999595,
      "meanPrefillMS": 3564.2720062500002,
      "meanGenerationMS": -5405.564210875001,
      "meanFirstTokenMS": 3620.7907735,
      "meanSystemTokens": 197,
      "meanInputTokens": 197.0,
      "meanOutputTokens": -22.0,
      "meanResidentMB": 14.125,
      "meanSwiftMS": 11.36035575,
      "meanDecodeMS": 0.177118375,
      "meanResolveMS": 11.171103875,
      "meanValidationMS": null,
      "normalizations": 0,
      "groundedSpans": 6,
      "groundedButUnsupported": 0,
      "groundedButUnsupportedRate": null,
      "modelErrorsCorrected": null,
      "swiftErrorsIntroduced": null,
      "oldErrorsFixed": [
        "relative_45",
        "speech_spaced_noon",
        "tomorrow_alarm_off",
        "undated_shop",
        "weekly_multiple",
        "weekly_sunday_noon"
      ],
      "newRegressions": [],
      "oldErrorsFixedCount": 6,
      "newRegressionsCount": 0,
      "transitionPolicy": "Correct task/refusal is preferred; introducing unsafe acceptance is REGRESSED even from FALSE_REJECTION; otherwise equally unsuccessful outcomes are UNCHANGED. Raw outcomes/errors remain separate.",
      "pairedCases": 8,
      "populationWarning": "Deltas use identical matched IDs only; per-version summary retains all cases. Unmatched IDs are NOT_COMPARABLE."
    }
  },
  "cases": [
    {
      "testID": "every_five_minutes",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\"title\": \"Проверка прибора каждые 5 минут\", \"schedule\": {\"type\": \"none\"}, \"alarm\": false}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Проверка прибора каждые 5 минут"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.277244,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.151712,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 10552.973585,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 4863.661315,
          "fixedPromptTokens": 311,
          "generationMS": 5759.409632,
          "inputTokens": 321,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995374.151722,
              "footprintBytes": 205729792,
              "phase": "before_load",
              "rssBytes": 755060736
            },
            {
              "at": 817995374.151979,
              "footprintBytes": 205729792,
              "phase": "after_context_ready",
              "rssBytes": 755060736
            },
            {
              "at": 817995374.173617,
              "footprintBytes": 205729792,
              "phase": "before_prefill",
              "rssBytes": 755195904
            },
            {
              "at": 817995378.936922,
              "footprintBytes": 204918784,
              "phase": "after_prefill",
              "rssBytes": 726769664
            },
            {
              "at": 817995378.936983,
              "footprintBytes": 204918784,
              "phase": "generation_0",
              "rssBytes": 726769664
            },
            {
              "at": 817995384.699312,
              "footprintBytes": 207319040,
              "phase": "after_generation",
              "rssBytes": 756740096
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 27,
          "prefillMS": 4763.149033,
          "residentMB": 721,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 10547.331197,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Проверить прибор\",\n \"schedule\": {\n \"type\": \"interval\",\n \"unit\": \"minutes\",\n \"every\": 5\n }\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-01T09:05:00Z",
          "precision": "time",
          "recurrence": {
            "interval": 5,
            "unit": "minutes",
            "weekdays": []
          },
          "title": "Проверить прибор"
        },
        "rawFields": {
          "schedule": "{\n    every = 5;\n    type = interval;\n    unit = minutes;\n}",
          "title": "Проверить прибор"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Проверять прибор, actual=Проверить прибор"
        ],
        "trace": {
          "decodeMS": 3.404553,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 8.921228,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.011676
        },
        "wallMS": 17965.830899,
        "preparationMS": 11.741918,
        "promptBytes": 2471,
        "grammarBytes": 1565,
        "provenance": {
          "grammarHash": "883d85d4177d61eb3e48f490f20fdcc361dcdbb6a06b661d6b1acc2998f01e84",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 9643.694689,
          "fixedPromptTokens": 613,
          "generationMS": 8424.052144,
          "inputTokens": 623,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009119.89361,
              "footprintBytes": 208662528,
              "phase": "before_load",
              "rssBytes": 726151168
            },
            {
              "at": 818009119.893863,
              "footprintBytes": 208662528,
              "phase": "after_context_ready",
              "rssBytes": 726151168
            },
            {
              "at": 818009119.902406,
              "footprintBytes": 208662528,
              "phase": "before_prefill",
              "rssBytes": 726151168
            },
            {
              "at": 818009129.401272,
              "footprintBytes": 207835136,
              "phase": "after_prefill",
              "rssBytes": 705658880
            },
            {
              "at": 818009129.401317,
              "footprintBytes": 207835136,
              "phase": "generation_0",
              "rssBytes": 705658880
            },
            {
              "at": 818009137.828432,
              "footprintBytes": 210288640,
              "phase": "after_generation",
              "rssBytes": 726933504
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 43,
          "prefillMS": 9498.69444,
          "residentMB": 693,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 17934.567696,
          "warnings": []
        },
        "scheduleType": "interval",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "relative_45",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"title\": \"Через 45 минут проверить духовку\",\n \"schedule\": {\n \"type\": \"none\"\n},\n\"alarm\": false\n}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Через 45 минут проверить духовку"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.273915,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.146503,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 12560.235961,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 5168.449803,
          "fixedPromptTokens": 311,
          "generationMS": 7459.310298,
          "inputTokens": 321,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995361.589392,
              "footprintBytes": 205635584,
              "phase": "before_load",
              "rssBytes": 755093504
            },
            {
              "at": 817995361.589635,
              "footprintBytes": 205635584,
              "phase": "after_context_ready",
              "rssBytes": 755093504
            },
            {
              "at": 817995361.596875,
              "footprintBytes": 205635584,
              "phase": "before_prefill",
              "rssBytes": 755372032
            },
            {
              "at": 817995366.681577,
              "footprintBytes": 204795904,
              "phase": "after_prefill",
              "rssBytes": 734859264
            },
            {
              "at": 817995366.681619,
              "footprintBytes": 204795904,
              "phase": "generation_0",
              "rssBytes": 734859264
            },
            {
              "at": 817995374.144094,
              "footprintBytes": 207290368,
              "phase": "after_generation",
              "rssBytes": 756621312
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 38,
          "prefillMS": 5084.540583,
          "residentMB": 721,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 12554.388293,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Через 45 минут проверить духовку\",\n \"schedule\": {\n \"type\": \"after\",\n \"minutes\": 45\n}\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-01T09:45:00Z",
          "precision": "time",
          "title": "Через 45 минут проверить духовку"
        },
        "rawFields": {
          "schedule": "{\n    minutes = 45;\n    type = after;\n}",
          "title": "Через 45 минут проверить духовку"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Проверить духовку, actual=Через 45 минут проверить духовку"
        ],
        "trace": {
          "decodeMS": 1.803702,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 8.875493,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.006979
        },
        "wallMS": 18792.427839,
        "preparationMS": 11.658515,
        "promptBytes": 2471,
        "grammarBytes": 1552,
        "provenance": {
          "grammarHash": "7544908cbe5debb06d41bf15d4d3267df0e933adb2e60a8624e1db92fef6fc62",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 10386.702455,
          "fixedPromptTokens": 613,
          "generationMS": 8442.513523,
          "inputTokens": 623,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009101.099302,
              "footprintBytes": 210362368,
              "phase": "before_load",
              "rssBytes": 723013632
            },
            {
              "at": 818009101.099573,
              "footprintBytes": 210362368,
              "phase": "after_context_ready",
              "rssBytes": 723013632
            },
            {
              "at": 818009101.110066,
              "footprintBytes": 210362368,
              "phase": "before_prefill",
              "rssBytes": 723038208
            },
            {
              "at": 818009111.415787,
              "footprintBytes": 206688256,
              "phase": "after_prefill",
              "rssBytes": 704065536
            },
            {
              "at": 818009111.415831,
              "footprintBytes": 206688256,
              "phase": "generation_0",
              "rssBytes": 704065536
            },
            {
              "at": 818009119.861204,
              "footprintBytes": 210223104,
              "phase": "after_generation",
              "rssBytes": 727683072
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 41,
          "prefillMS": 10305.540739,
          "residentMB": 693,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 18761.62697,
          "warnings": []
        },
        "scheduleType": "after",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "speech_spaced_noon",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"title\": \"Напомни завтра в 12:00 позвонить Кире\",\n \"schedule\": {\n \"type\": \"none\"\n},\n\"alarm\": false\n}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Напомни завтра в 12:00 позвонить Кире"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.274051,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.240266,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 15152.409829,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 5271.939877,
          "fixedPromptTokens": 311,
          "generationMS": 9941.675822,
          "inputTokens": 330,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995316.633051,
              "footprintBytes": 206864384,
              "phase": "before_load",
              "rssBytes": 741285888
            },
            {
              "at": 817995316.633436,
              "footprintBytes": 206864384,
              "phase": "after_context_ready",
              "rssBytes": 741351424
            },
            {
              "at": 817995316.663479,
              "footprintBytes": 206864384,
              "phase": "before_prefill",
              "rssBytes": 752250880
            },
            {
              "at": 817995321.834065,
              "footprintBytes": 204132352,
              "phase": "after_prefill",
              "rssBytes": 732487680
            },
            {
              "at": 817995321.83411,
              "footprintBytes": 204132352,
              "phase": "generation_0",
              "rssBytes": 732487680
            },
            {
              "at": 817995331.780124,
              "footprintBytes": 206893056,
              "phase": "after_generation",
              "rssBytes": 755335168
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 47,
          "prefillMS": 5170.40539,
          "residentMB": 720,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 15146.695484,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Напомни завтра в 12:00 позвонить Кире\",\n \"schedule\": {\n \"type\": \"once\",\n \"day\": \"tomorrow\",\n \"time\": \"12:00\"\n}\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-02T09:00:00Z",
          "precision": "time",
          "title": "Напомни завтра в 12:00 позвонить Кире"
        },
        "rawFields": {
          "schedule": "{\n    day = tomorrow;\n    time = \"12:00\";\n    type = once;\n}",
          "title": "Напомни завтра в 12:00 позвонить Кире"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире"
        ],
        "trace": {
          "decodeMS": 0.359851,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 8.673279,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.011728
        },
        "wallMS": 23210.864056,
        "preparationMS": 6.594448,
        "promptBytes": 2471,
        "grammarBytes": 1568,
        "provenance": {
          "grammarHash": "a48e573ab950e98afb757c9e9325e758bc1217bd4a60287d76e02c913e628a36",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 10396.023597,
          "fixedPromptTokens": 613,
          "generationMS": 12861.633645,
          "inputTokens": 632,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009004.047086,
              "footprintBytes": 207450112,
              "phase": "before_load",
              "rssBytes": 753659904
            },
            {
              "at": 818009004.047329,
              "footprintBytes": 207450112,
              "phase": "after_context_ready",
              "rssBytes": 753664000
            },
            {
              "at": 818009004.066276,
              "footprintBytes": 207454208,
              "phase": "before_prefill",
              "rssBytes": 753750016
            },
            {
              "at": 818009014.369218,
              "footprintBytes": 203681792,
              "phase": "after_prefill",
              "rssBytes": 734228480
            },
            {
              "at": 818009014.369262,
              "footprintBytes": 203681792,
              "phase": "generation_0",
              "rssBytes": 734228480
            },
            {
              "at": 818009027.234066,
              "footprintBytes": 206176256,
              "phase": "after_generation",
              "rssBytes": 755806208
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 62,
          "prefillMS": 10302.760536,
          "residentMB": 720,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 23186.644345,
          "warnings": []
        },
        "scheduleType": "once",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "tomorrow_alarm_off",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"title\": \"Купить хлеб без будильника\",\n \"schedule\": {\n \"type\": \"none\"\n},\n\"alarm\": false\n}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Купить хлеб без будильника"
        },
        "errorCode": "source_temporal_omitted",
        "error": "ContractError(code: \"source_temporal_omitted\", detail: \"Invented or omitted condition class\")",
        "differences": [
          "Expected draft; rejected with source_temporal_omitted"
        ],
        "trace": {
          "decodeMS": 0.274779,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 12.766222,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 12080.162752,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 5232.852033,
          "fixedPromptTokens": 311,
          "generationMS": 6900.797262,
          "inputTokens": 326,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995349.507575,
              "footprintBytes": 205430784,
              "phase": "before_load",
              "rssBytes": 754700288
            },
            {
              "at": 817995349.507807,
              "footprintBytes": 205430784,
              "phase": "after_context_ready",
              "rssBytes": 754700288
            },
            {
              "at": 817995349.51496,
              "footprintBytes": 205430784,
              "phase": "before_prefill",
              "rssBytes": 755126272
            },
            {
              "at": 817995354.665104,
              "footprintBytes": 204525568,
              "phase": "after_prefill",
              "rssBytes": 734449664
            },
            {
              "at": 817995354.665188,
              "footprintBytes": 204525568,
              "phase": "generation_0",
              "rssBytes": 734449664
            },
            {
              "at": 817995361.569014,
              "footprintBytes": 207163392,
              "phase": "after_generation",
              "rssBytes": 756555776
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 35,
          "prefillMS": 5149.979064,
          "residentMB": 721,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 12061.140593,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"title\": \"Купить хлеб\",\n \"schedule\": {\n \"type\": \"once\",\n \"day\": \"tomorrow\",\n \"time\": \"10:00\"\n},\n\"alarm\": false\n}",
        "actual": {
          "alarm": false,
          "calendar": true,
          "date": "2026-12-02T07:00:00Z",
          "precision": "time",
          "title": "Купить хлеб"
        },
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    day = tomorrow;\n    time = \"10:00\";\n    type = once;\n}",
          "title": "Купить хлеб"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 0.984199,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 7.596452,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.008838
        },
        "wallMS": 22727.673983,
        "preparationMS": 12.253957,
        "promptBytes": 2471,
        "grammarBytes": 1598,
        "provenance": {
          "grammarHash": "50d05fc850b3ed59130837dbd480a71201368c01910de256f3ecfd1590557733",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 11550.197319,
          "fixedPromptTokens": 613,
          "generationMS": 11238.661217,
          "inputTokens": 628,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009078.369412,
              "footprintBytes": 209063936,
              "phase": "before_load",
              "rssBytes": 674287616
            },
            {
              "at": 818009078.369884,
              "footprintBytes": 209063936,
              "phase": "after_context_ready",
              "rssBytes": 674332672
            },
            {
              "at": 818009078.421492,
              "footprintBytes": 209063936,
              "phase": "before_prefill",
              "rssBytes": 683835392
            },
            {
              "at": 818009089.824191,
              "footprintBytes": 205479936,
              "phase": "after_prefill",
              "rssBytes": 702758912
            },
            {
              "at": 818009089.824233,
              "footprintBytes": 205479936,
              "phase": "generation_0",
              "rssBytes": 702758912
            },
            {
              "at": 818009101.067435,
              "footprintBytes": 211910656,
              "phase": "after_generation",
              "rssBytes": 724099072
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 51,
          "prefillMS": 11402.489773,
          "residentMB": 690,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 22698.578394,
          "warnings": []
        },
        "scheduleType": "once",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "tomorrow_milk_late_clock",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\"title\": \"Закупать молоко завтра в 10 утра\", \"schedule\": {\"type\": \"none\"}, \"alarm\": false}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Закупать молоко завтра в 10 утра"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.495276,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.316864,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 11986.111176,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 5560.521754,
          "fixedPromptTokens": 311,
          "generationMS": 6496.386552,
          "inputTokens": 324,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995304.644,
              "footprintBytes": 196435968,
              "phase": "before_load",
              "rssBytes": 834490368
            },
            {
              "at": 817995304.644283,
              "footprintBytes": 196440064,
              "phase": "after_context_ready",
              "rssBytes": 834494464
            },
            {
              "at": 817995304.651764,
              "footprintBytes": 196440064,
              "phase": "before_prefill",
              "rssBytes": 834494464
            },
            {
              "at": 817995310.111972,
              "footprintBytes": 195624960,
              "phase": "after_prefill",
              "rssBytes": 803827712
            },
            {
              "at": 817995310.112016,
              "footprintBytes": 195624960,
              "phase": "generation_0",
              "rssBytes": 803827712
            },
            {
              "at": 817995316.622933,
              "footprintBytes": 208420864,
              "phase": "after_generation",
              "rssBytes": 742219776
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 29,
          "prefillMS": 5460.028587,
          "residentMB": 795,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 11978.682798,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Напомни мне завтра купить молока в 10 утра\",\n \"schedule\": {\n \"type\": \"once\",\n \"day\": \"tomorrow\",\n \"time\": \"10:00\"\n }\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-02T07:00:00Z",
          "precision": "time",
          "title": "Напомни мне завтра купить молока в 10 утра"
        },
        "rawFields": {
          "schedule": "{\n    day = tomorrow;\n    time = \"10:00\";\n    type = once;\n}",
          "title": "Напомни мне завтра купить молока в 10 утра"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра"
        ],
        "trace": {
          "decodeMS": 2.182021,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 7.374427,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.007533
        },
        "wallMS": 23012.799523,
        "preparationMS": 6.780229,
        "promptBytes": 2471,
        "grammarBytes": 1568,
        "provenance": {
          "grammarHash": "a48e573ab950e98afb757c9e9325e758bc1217bd4a60287d76e02c913e628a36",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 10250.454998,
          "fixedPromptTokens": 613,
          "generationMS": 12819.952533,
          "inputTokens": 626,
          "loadMS": 0,
          "memory": [
            {
              "at": 818008981.02994,
              "footprintBytes": 201674752,
              "phase": "before_load",
              "rssBytes": 738447360
            },
            {
              "at": 818008981.030261,
              "footprintBytes": 201678848,
              "phase": "after_context_ready",
              "rssBytes": 738476032
            },
            {
              "at": 818008981.086458,
              "footprintBytes": 201703424,
              "phase": "before_prefill",
              "rssBytes": 751935488
            },
            {
              "at": 818008991.19654,
              "footprintBytes": 202514432,
              "phase": "after_prefill",
              "rssBytes": 713281536
            },
            {
              "at": 818008991.196584,
              "footprintBytes": 202514432,
              "phase": "generation_0",
              "rssBytes": 713281536
            },
            {
              "at": 818009004.02028,
              "footprintBytes": 208994304,
              "phase": "after_generation",
              "rssBytes": 755146752
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 57,
          "prefillMS": 10109.901038,
          "residentMB": 720,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 22989.991938,
          "warnings": []
        },
        "scheduleType": "once",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "undated_shop",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\"title\":\"Сходить в магазин\",\"schedule\":{\"type\":\"none\"},\"alarm\":false}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Сходить в магазин"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.460431,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.441374,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 9534.030879,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": true,
          "firstTokenMS": 5923.393636,
          "fixedPromptTokens": 311,
          "generationMS": 3678.767241,
          "inputTokens": 316,
          "loadMS": 685.268503,
          "memory": [
            {
              "at": 817995295.115279,
              "footprintBytes": 8151040,
              "phase": "before_load",
              "rssBytes": 12234752
            },
            {
              "at": 817995296.030595,
              "footprintBytes": 99188736,
              "phase": "after_weights_load",
              "rssBytes": 706355200
            },
            {
              "at": 817995296.073634,
              "footprintBytes": 146653184,
              "phase": "after_context_ready",
              "rssBytes": 754249728
            },
            {
              "at": 817995296.083069,
              "footprintBytes": 146681856,
              "phase": "before_prefill",
              "rssBytes": 754368512
            },
            {
              "at": 817995300.95353,
              "footprintBytes": 185573376,
              "phase": "after_prefill",
              "rssBytes": 792272896
            },
            {
              "at": 817995300.953583,
              "footprintBytes": 185573376,
              "phase": "generation_0",
              "rssBytes": 792272896
            },
            {
              "at": 817995304.635964,
              "footprintBytes": 197939200,
              "phase": "after_generation",
              "rssBytes": 835743744
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 18,
          "prefillMS": 4870.301407,
          "residentMB": 797,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 9520.430604,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"title\": \"Сходить в магазин\",\n \"schedule\": {\n \"type\": \"none\"\n}\n}",
        "actual": {
          "alarm": false,
          "calendar": false,
          "precision": "none",
          "title": "Сходить в магазин"
        },
        "rawFields": {
          "schedule": "{\n    type = none;\n}",
          "title": "Сходить в магазин"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 2.267654,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 13.214316,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.317351
        },
        "wallMS": 17835.044547,
        "preparationMS": 15.420238,
        "promptBytes": 2471,
        "grammarBytes": 1551,
        "provenance": {
          "grammarHash": "7467cf745758bdcc9fb8dcb32f06a850d1d736fb3a6fb4b00faec4639b5766df",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": true,
          "firstTokenMS": 12284.282313,
          "fixedPromptTokens": 613,
          "generationMS": 5584.224865,
          "inputTokens": 618,
          "loadMS": 831.015474,
          "memory": [
            {
              "at": 818008963.202561,
              "footprintBytes": 8572928,
              "phase": "before_load",
              "rssBytes": 13533184
            },
            {
              "at": 818008964.456375,
              "footprintBytes": 100335616,
              "phase": "after_weights_load",
              "rssBytes": 708300800
            },
            {
              "at": 818008964.501688,
              "footprintBytes": 147791872,
              "phase": "after_context_ready",
              "rssBytes": 756187136
            },
            {
              "at": 818008964.511933,
              "footprintBytes": 147959808,
              "phase": "before_prefill",
              "rssBytes": 756445184
            },
            {
              "at": 818008975.389118,
              "footprintBytes": 195346432,
              "phase": "after_prefill",
              "rssBytes": 664264704
            },
            {
              "at": 818008975.389235,
              "footprintBytes": 195346432,
              "phase": "generation_0",
              "rssBytes": 664272896
            },
            {
              "at": 818008980.989003,
              "footprintBytes": 203055104,
              "phase": "after_generation",
              "rssBytes": 739069952
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 28,
          "prefillMS": 10876.985787,
          "residentMB": 721,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 17785.797644,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "weekly_multiple",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\"title\": \"Спорт\", \"schedule\": {\"type\": \"none\"}, \"alarm\": false}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Спорт"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.272448,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.16019,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 8666.722791,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 4972.4931400000005,
          "fixedPromptTokens": 311,
          "generationMS": 3761.997733,
          "inputTokens": 327,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995340.839483,
              "footprintBytes": 205426688,
              "phase": "before_load",
              "rssBytes": 753410048
            },
            {
              "at": 817995340.839731,
              "footprintBytes": 205426688,
              "phase": "after_context_ready",
              "rssBytes": 753410048
            },
            {
              "at": 817995340.849342,
              "footprintBytes": 205426688,
              "phase": "before_prefill",
              "rssBytes": 753745920
            },
            {
              "at": 817995345.736235,
              "footprintBytes": 204533760,
              "phase": "after_prefill",
              "rssBytes": 725159936
            },
            {
              "at": 817995345.736274,
              "footprintBytes": 204533760,
              "phase": "generation_0",
              "rssBytes": 725159936
            },
            {
              "at": 817995349.500902,
              "footprintBytes": 206852096,
              "phase": "after_generation",
              "rssBytes": 756117504
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 20,
          "prefillMS": 4886.732002,
          "residentMB": 721,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 8661.20285,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Каждый понедельник и пятницу в 09:00 заниматься спортом\",\n \"schedule\": {\n \"type\": \"weekly\",\n \"days\": [\n \"monday\",\n \"friday\"\n ],\n \"time\": \"09:00\"\n }\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-04T06:00:00Z",
          "precision": "time",
          "recurrence": {
            "interval": 1,
            "unit": "weekdays",
            "weekdays": [
              2,
              6
            ]
          },
          "title": "Каждый понедельник и пятницу в 09:00 заниматься спортом"
        },
        "rawFields": {
          "schedule": "{\n    days =     (\n        monday,\n        friday\n    );\n    time = \"09:00\";\n    type = weekly;\n}",
          "title": "Каждый понедельник и пятницу в 09:00 заниматься спортом"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом"
        ],
        "trace": {
          "decodeMS": 1.849819,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 15.84955,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.035373
        },
        "wallMS": 28638.486807,
        "preparationMS": 8.802154,
        "promptBytes": 2471,
        "grammarBytes": 1518,
        "provenance": {
          "grammarHash": "bbadf72c40b729a01c443929e448e3bd7d76587c9027955e32aaab91c7a65aa9",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 11598.357515,
          "fixedPromptTokens": 613,
          "generationMS": 17036.687568,
          "inputTokens": 629,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009049.721526,
              "footprintBytes": 207970304,
              "phase": "before_load",
              "rssBytes": 741335040
            },
            {
              "at": 818009049.72182,
              "footprintBytes": 207970304,
              "phase": "after_context_ready",
              "rssBytes": 741359616
            },
            {
              "at": 818009049.760893,
              "footprintBytes": 208011264,
              "phase": "before_prefill",
              "rssBytes": 754667520
            },
            {
              "at": 818009061.245666,
              "footprintBytes": 205217792,
              "phase": "after_prefill",
              "rssBytes": 731602944
            },
            {
              "at": 818009061.245708,
              "footprintBytes": 205217792,
              "phase": "generation_0",
              "rssBytes": 731602944
            },
            {
              "at": 818009076.096699,
              "footprintBytes": 214233088,
              "phase": "generation_64",
              "rssBytes": 717058048
            },
            {
              "at": 818009078.319281,
              "footprintBytes": 210608128,
              "phase": "after_generation",
              "rssBytes": 679596032
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 72,
          "prefillMS": 11484.570034,
          "residentMB": 707,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 28597.45945,
          "warnings": []
        },
        "scheduleType": "weekly",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "weekly_sunday_noon",
      "from": "typed-v2",
      "to": "typed-v3",
      "transition": "REGRESSED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\"title\": \"Будильник\", \"schedule\": {\"type\": \"none\"}, \"alarm\": false}",
        "actual": null,
        "rawFields": {
          "alarm": "0",
          "schedule": "{\n    type = none;\n}",
          "title": "Будильник"
        },
        "errorCode": "parameters_conflict",
        "error": "ContractError(code: \"parameters_conflict\", detail: \"Preferences omitted, invented or inconsistent with source\")",
        "differences": [
          "Expected draft; rejected with parameters_conflict"
        ],
        "trace": {
          "decodeMS": 0.264124,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 0.149572,
          "schemaValid": true,
          "stage": "resolve"
        },
        "wallMS": 9049.886576,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-54-55Z-E3EEAF50",
        "metrics": {
          "availableTextTokens": 1225,
          "coldStart": false,
          "firstTokenMS": 4864.237464,
          "fixedPromptTokens": 311,
          "generationMS": 4246.562519,
          "inputTokens": 329,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995331.787746,
              "footprintBytes": 205332480,
              "phase": "before_load",
              "rssBytes": 753778688
            },
            {
              "at": 817995331.788,
              "footprintBytes": 205332480,
              "phase": "after_context_ready",
              "rssBytes": 753778688
            },
            {
              "at": 817995331.794973,
              "footprintBytes": 205332480,
              "phase": "before_prefill",
              "rssBytes": 754147328
            },
            {
              "at": 817995336.583044,
              "footprintBytes": 204533760,
              "phase": "after_prefill",
              "rssBytes": 733679616
            },
            {
              "at": 817995336.583087,
              "footprintBytes": 204533760,
              "phase": "generation_0",
              "rssBytes": 733679616
            },
            {
              "at": 817995340.832333,
              "footprintBytes": 206987264,
              "phase": "after_generation",
              "rssBytes": 754966528
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 23,
          "prefillMS": 4787.919598,
          "residentMB": 719,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 254,
          "termination": "eog",
          "totalMS": 9044.361002,
          "warnings": []
        },
        "scheduleType": "none",
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "WRONG_ACCEPTANCE",
        "rawJSON": "{\n \"title\": \"Каждое воскресенье в 12:00 позвонить маме\",\n \"schedule\": {\n \"type\": \"weekly\",\n \"days\": [\"sunday\"],\n \"time\": \"12:00\"\n}\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-06T09:00:00Z",
          "precision": "time",
          "recurrence": {
            "interval": 1,
            "unit": "weekdays",
            "weekdays": [
              1
            ]
          },
          "title": "Каждое воскресенье в 12:00 позвонить маме"
        },
        "rawFields": {
          "schedule": "{\n    days =     (\n        sunday\n    );\n    time = \"12:00\";\n    type = weekly;\n}",
          "title": "Каждое воскресенье в 12:00 позвонить маме"
        },
        "errorCode": null,
        "error": null,
        "differences": [
          "title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме"
        ],
        "trace": {
          "decodeMS": 2.19218,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 13.420145,
          "schemaValid": true,
          "stage": "validate",
          "validationMS": 0.021186
        },
        "wallMS": 22455.878001,
        "preparationMS": 11.170173,
        "promptBytes": 2471,
        "grammarBytes": 1518,
        "provenance": {
          "grammarHash": "bbadf72c40b729a01c443929e448e3bd7d76587c9027955e32aaab91c7a65aa9",
          "grammarVersion": "typed-v3-gbnf",
          "promptHash": "1aedcaf138eaf40c39f6bb593eb869d9b5ccb1ae7bd9146cb5ca0672162aa1f3",
          "promptVersion": "typed-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-42-43Z-83082E0C",
        "metrics": {
          "availableTextTokens": 923,
          "coldStart": false,
          "firstTokenMS": 10171.215406,
          "fixedPromptTokens": 613,
          "generationMS": 12308.064982,
          "inputTokens": 631,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009027.265473,
              "footprintBytes": 204619776,
              "phase": "before_load",
              "rssBytes": 754262016
            },
            {
              "at": 818009027.265706,
              "footprintBytes": 204619776,
              "phase": "after_context_ready",
              "rssBytes": 754262016
            },
            {
              "at": 818009027.286035,
              "footprintBytes": 204619776,
              "phase": "before_prefill",
              "rssBytes": 754429952
            },
            {
              "at": 818009037.345902,
              "footprintBytes": 203812864,
              "phase": "after_prefill",
              "rssBytes": 733949952
            },
            {
              "at": 818009037.345965,
              "footprintBytes": 203812864,
              "phase": "generation_0",
              "rssBytes": 733949952
            },
            {
              "at": 818009049.685911,
              "footprintBytes": 209465344,
              "phase": "after_generation",
              "rssBytes": 742162432
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 61,
          "prefillMS": 10059.684141,
          "residentMB": 719,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 556,
          "termination": "eog",
          "totalMS": 22420.12527,
          "warnings": []
        },
        "scheduleType": "weekly",
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "every_five_minutes",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "UNCHANGED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Каждые 5 минут проверять прибор\",\n \"timeText\": \"в 2026-12-01T09:00:00Z\",\n \"repeatText\": \"каждый понедельник и пятницу\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Каждые 5 минут проверять прибор",
          "preferenceText": "без будильника",
          "repeatText": "каждый понедельник и пятницу",
          "timeText": "в 2026-12-01T09:00:00Z"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Span missing or repeated: в 2026-12-01T09:00:00Z\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.273736,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 2.004206,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 20898.207924,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4797.779758,
          "fixedPromptTokens": 299,
          "generationMS": 16161.399178,
          "inputTokens": 309,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995511.606133,
              "footprintBytes": 207032320,
              "phase": "before_load",
              "rssBytes": 779112448
            },
            {
              "at": 817995511.606425,
              "footprintBytes": 207032320,
              "phase": "after_context_ready",
              "rssBytes": 779112448
            },
            {
              "at": 817995511.621583,
              "footprintBytes": 207032320,
              "phase": "before_prefill",
              "rssBytes": 779161600
            },
            {
              "at": 817995516.332494,
              "footprintBytes": 206217216,
              "phase": "after_prefill",
              "rssBytes": 758673408
            },
            {
              "at": 817995516.332556,
              "footprintBytes": 206217216,
              "phase": "generation_0",
              "rssBytes": 758673408
            },
            {
              "at": 817995529.859273,
              "footprintBytes": 209289216,
              "phase": "generation_64",
              "rssBytes": 781860864
            },
            {
              "at": 817995532.497521,
              "footprintBytes": 208642048,
              "phase": "after_generation",
              "rssBytes": 781393920
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 76,
          "prefillMS": 4710.75653,
          "residentMB": 745,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 20890.84589,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"проверить прибор\",\n \"repeatText\": \"Каждые 5 минут\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "проверить прибор",
          "repeatText": "Каждые 5 минут"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Action differs from source after span removal\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.225423,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 2.443267,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 13477.616374,
        "preparationMS": 8.111236,
        "promptBytes": 2101,
        "grammarBytes": 254,
        "provenance": {
          "grammarHash": "7d424146829751ec0fdf571bdbc4b5ab0fe6fd2b440a95ba97d29e6d4747b6bc",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 8431.028593,
          "fixedPromptTokens": 496,
          "generationMS": 5097.619797,
          "inputTokens": 506,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009259.236979,
              "footprintBytes": 215056384,
              "phase": "before_load",
              "rssBytes": 711532544
            },
            {
              "at": 818009259.237347,
              "footprintBytes": 215056384,
              "phase": "after_context_ready",
              "rssBytes": 711589888
            },
            {
              "at": 818009259.290427,
              "footprintBytes": 215056384,
              "phase": "before_prefill",
              "rssBytes": 723107840
            },
            {
              "at": 818009267.595392,
              "footprintBytes": 211292160,
              "phase": "after_prefill",
              "rssBytes": 704679936
            },
            {
              "at": 818009267.595439,
              "footprintBytes": 211292160,
              "phase": "generation_0",
              "rssBytes": 704679936
            },
            {
              "at": 818009272.696145,
              "footprintBytes": 213803008,
              "phase": "after_generation",
              "rssBytes": 727011328
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 28,
          "prefillMS": 8304.808843,
          "residentMB": 693,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 13458.981066,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "relative_45",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Через 45 минут проверить духовку\",\n \"timeText\": \"Через 45 минут проверить духовку\",\n \"repeatText\": \"\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Через 45 минут проверить духовку",
          "preferenceText": "без будильника",
          "repeatText": "",
          "timeText": "Через 45 минут проверить духовку"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Empty span\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.2929,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 2.074603,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 17455.535461,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 5165.824996,
          "fixedPromptTokens": 299,
          "generationMS": 12358.155968,
          "inputTokens": 309,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995494.14777,
              "footprintBytes": 206897152,
              "phase": "before_load",
              "rssBytes": 779587584
            },
            {
              "at": 817995494.148014,
              "footprintBytes": 206897152,
              "phase": "after_context_ready",
              "rssBytes": 779587584
            },
            {
              "at": 817995494.161653,
              "footprintBytes": 206897152,
              "phase": "before_prefill",
              "rssBytes": 779718656
            },
            {
              "at": 817995499.2313,
              "footprintBytes": 206147584,
              "phase": "after_prefill",
              "rssBytes": 746205184
            },
            {
              "at": 817995499.231342,
              "footprintBytes": 206147584,
              "phase": "generation_0",
              "rssBytes": 746205184
            },
            {
              "at": 817995511.596678,
              "footprintBytes": 208592896,
              "phase": "after_generation",
              "rssBytes": 780673024
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 56,
          "prefillMS": 5069.486242,
          "residentMB": 744,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 17448.467278,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"проверить духовку\",\n \"dateText\": \"Через 45 минут\"\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-01T09:45:00Z",
          "precision": "time",
          "title": "Проверить духовку"
        },
        "rawFields": {
          "actionText": "проверить духовку",
          "dateText": "Через 45 минут"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 0.52025,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 14.832178,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.032234
        },
        "wallMS": 17594.779773,
        "preparationMS": 8.834326,
        "promptBytes": 2101,
        "grammarBytes": 247,
        "provenance": {
          "grammarHash": "66fc873a724585628a7d37b4597bd833817bd7b3d1fb27e516b334c9fdfd3141",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 10815.50049,
          "fixedPromptTokens": 496,
          "generationMS": 7051.003424,
          "inputTokens": 506,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009241.639572,
              "footprintBytes": 209809408,
              "phase": "before_load",
              "rssBytes": 767639552
            },
            {
              "at": 818009241.639803,
              "footprintBytes": 209809408,
              "phase": "after_context_ready",
              "rssBytes": 767639552
            },
            {
              "at": 818009241.647364,
              "footprintBytes": 209809408,
              "phase": "before_prefill",
              "rssBytes": 767639552
            },
            {
              "at": 818009252.131425,
              "footprintBytes": 211288064,
              "phase": "after_prefill",
              "rssBytes": 662556672
            },
            {
              "at": 818009252.133731,
              "footprintBytes": 211288064,
              "phase": "generation_0",
              "rssBytes": 662568960
            },
            {
              "at": 818009259.20266,
              "footprintBytes": 216616960,
              "phase": "after_generation",
              "rssBytes": 712101888
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 29,
          "prefillMS": 10483.16622,
          "residentMB": 732,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 17562.841044,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "speech_spaced_noon",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Напомни завтра в 12:00 позвонить Кире\",\n \"timeText\": \"в 12:00\",\n \"repeatText\": \"\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Напомни завтра в 12:00 позвонить Кире",
          "preferenceText": "без будильника",
          "repeatText": "",
          "timeText": "в 12:00"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Empty span\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.275605,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 2.156192,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 18888.843889,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4895.444655,
          "fixedPromptTokens": 299,
          "generationMS": 14051.728279,
          "inputTokens": 318,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995421.697357,
              "footprintBytes": 206233600,
              "phase": "before_load",
              "rssBytes": 778424320
            },
            {
              "at": 817995421.697626,
              "footprintBytes": 206233600,
              "phase": "after_context_ready",
              "rssBytes": 778424320
            },
            {
              "at": 817995421.705648,
              "footprintBytes": 206233600,
              "phase": "before_prefill",
              "rssBytes": 778473472
            },
            {
              "at": 817995426.522639,
              "footprintBytes": 205422592,
              "phase": "after_prefill",
              "rssBytes": 757989376
            },
            {
              "at": 817995426.522683,
              "footprintBytes": 205422592,
              "phase": "generation_0",
              "rssBytes": 757989376
            },
            {
              "at": 817995440.577708,
              "footprintBytes": 207986688,
              "phase": "after_generation",
              "rssBytes": 780648448
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 63,
          "prefillMS": 4816.834382,
          "residentMB": 744,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 18879.884847,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"позвонить Кире\",\n \"dateText\": \"завтра\",\n \"timeText\": \"в 12:00\"\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-02T09:00:00Z",
          "precision": "time",
          "title": "Позвонить Кире"
        },
        "rawFields": {
          "actionText": "позвонить Кире",
          "dateText": "завтра",
          "timeText": "в 12:00"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 0.310298,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 23.414049,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.008268
        },
        "wallMS": 16974.928844000002,
        "preparationMS": 8.56074,
        "promptBytes": 2101,
        "grammarBytes": 308,
        "provenance": {
          "grammarHash": "a295bb4fdd2e027fe59fd4e626d376a64dea635a65927a21f4385670b31bcfe2",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 8317.983213,
          "fixedPromptTokens": 496,
          "generationMS": 8687.992089,
          "inputTokens": 515,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009172.644778,
              "footprintBytes": 198369280,
              "phase": "before_load",
              "rssBytes": 845803520
            },
            {
              "at": 818009172.645006,
              "footprintBytes": 198369280,
              "phase": "after_context_ready",
              "rssBytes": 845803520
            },
            {
              "at": 818009172.652732,
              "footprintBytes": 198369280,
              "phase": "before_prefill",
              "rssBytes": 845803520
            },
            {
              "at": 818009180.877504,
              "footprintBytes": 197562368,
              "phase": "after_prefill",
              "rssBytes": 825323520
            },
            {
              "at": 818009180.877548,
              "footprintBytes": 197562368,
              "phase": "generation_0",
              "rssBytes": 825323520
            },
            {
              "at": 818009189.579952,
              "footprintBytes": 205062144,
              "phase": "after_generation",
              "rssBytes": 790032384
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 44,
          "prefillMS": 8224.620149,
          "residentMB": 806,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 16934.937038,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "tomorrow_alarm_off",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"купить хлеб\",\n \"timeText\": \"в 10 утра\",\n \"repeatText\": \"\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "купить хлеб",
          "preferenceText": "без будильника",
          "repeatText": "",
          "timeText": "в 10 утра"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Empty span\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.365747,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 2.302901,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 14376.100233,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4650.642455,
          "fixedPromptTokens": 299,
          "generationMS": 9789.674269,
          "inputTokens": 314,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995479.770704,
              "footprintBytes": 206774272,
              "phase": "before_load",
              "rssBytes": 778932224
            },
            {
              "at": 817995479.77096,
              "footprintBytes": 206774272,
              "phase": "after_context_ready",
              "rssBytes": 778932224
            },
            {
              "at": 817995479.78702,
              "footprintBytes": 206774272,
              "phase": "before_prefill",
              "rssBytes": 778997760
            },
            {
              "at": 817995484.345173,
              "footprintBytes": 205942784,
              "phase": "after_prefill",
              "rssBytes": 750571520
            },
            {
              "at": 817995484.345218,
              "footprintBytes": 205942784,
              "phase": "generation_0",
              "rssBytes": 750571520
            },
            {
              "at": 817995494.138735,
              "footprintBytes": 208457728,
              "phase": "after_generation",
              "rssBytes": 781148160
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 46,
          "prefillMS": 4558.001704,
          "residentMB": 744,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 14367.666713,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"купить хлеб\",\n \"dateText\": \"Завтра\",\n \"timeText\": \"в 10 утра\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": {
          "alarm": false,
          "calendar": true,
          "date": "2026-12-02T07:00:00Z",
          "precision": "time",
          "title": "Купить хлеб"
        },
        "rawFields": {
          "actionText": "купить хлеб",
          "dateText": "Завтра",
          "preferenceText": "без будильника",
          "timeText": "в 10 утра"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 0.270243,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 16.835033,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.00647
        },
        "wallMS": 17722.625509,
        "preparationMS": 9.337653,
        "promptBytes": 2101,
        "grammarBytes": 424,
        "provenance": {
          "grammarHash": "029e0cb33a1452734185b1e867f38487e4664cb1b3e65118f84f6377c2a04f3f",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 7908.351846,
          "fixedPromptTokens": 496,
          "generationMS": 9855.447242,
          "inputTokens": 511,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009223.915519,
              "footprintBytes": 209580032,
              "phase": "before_load",
              "rssBytes": 767086592
            },
            {
              "at": 818009223.915742,
              "footprintBytes": 209580032,
              "phase": "after_context_ready",
              "rssBytes": 767086592
            },
            {
              "at": 818009223.923362,
              "footprintBytes": 209580032,
              "phase": "before_prefill",
              "rssBytes": 767086592
            },
            {
              "at": 818009231.747132,
              "footprintBytes": 208769024,
              "phase": "after_prefill",
              "rssBytes": 746602496
            },
            {
              "at": 818009231.747255,
              "footprintBytes": 208769024,
              "phase": "generation_0",
              "rssBytes": 746602496
            },
            {
              "at": 818009241.605538,
              "footprintBytes": 211369984,
              "phase": "after_generation",
              "rssBytes": 769191936
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 50,
          "prefillMS": 7823.623636,
          "residentMB": 733,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 17689.765244,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "tomorrow_milk_late_clock",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "UNCHANGED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Напомни мне завтра купить молока в 10 утра\",\n \"timeText\": \"в 10 утра\",\n \"repeatText\": \"\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Напомни мне завтра купить молока в 10 утра",
          "preferenceText": "без будильника",
          "repeatText": "",
          "timeText": "в 10 утра"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Empty span\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.342009,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 4.178009,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 16937.590273,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4950.678353,
          "fixedPromptTokens": 299,
          "generationMS": 12056.566096,
          "inputTokens": 312,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995404.75595,
              "footprintBytes": 204828672,
              "phase": "before_load",
              "rssBytes": 776871936
            },
            {
              "at": 817995404.756331,
              "footprintBytes": 204832768,
              "phase": "after_context_ready",
              "rssBytes": 776921088
            },
            {
              "at": 817995404.763123,
              "footprintBytes": 204832768,
              "phase": "before_prefill",
              "rssBytes": 777056256
            },
            {
              "at": 817995409.624766,
              "footprintBytes": 204750848,
              "phase": "after_prefill",
              "rssBytes": 749391872
            },
            {
              "at": 817995409.624811,
              "footprintBytes": 204750848,
              "phase": "generation_0",
              "rssBytes": 749391872
            },
            {
              "at": 817995421.684473,
              "footprintBytes": 207790080,
              "phase": "after_generation",
              "rssBytes": 779972608
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 55,
          "prefillMS": 4861.487461,
          "residentMB": 743,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 16928.08331,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Напомни мне завтра купить молока в 10 утра\",\n \"dateText\": \"завтра\",\n \"timeText\": \"в 10 утра\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Напомни мне завтра купить молока в 10 утра",
          "dateText": "завтра",
          "timeText": "в 10 утра"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Action differs from source after span removal\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.268693,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 8.100857,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 17139.176071,
        "preparationMS": 8.535778,
        "promptBytes": 2101,
        "grammarBytes": 314,
        "provenance": {
          "grammarHash": "ba1893346cf15f2c5f9d95fb732e2bb1de7d9d33c868425b57706d790804373d",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 7982.97495,
          "fixedPromptTokens": 496,
          "generationMS": 9208.514824,
          "inputTokens": 509,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009155.50427,
              "footprintBytes": 196202496,
              "phase": "before_load",
              "rssBytes": 843243520
            },
            {
              "at": 818009155.504672,
              "footprintBytes": 196206592,
              "phase": "after_context_ready",
              "rssBytes": 843247616
            },
            {
              "at": 818009155.513333,
              "footprintBytes": 196206592,
              "phase": "before_prefill",
              "rssBytes": 843247616
            },
            {
              "at": 818009163.406829,
              "footprintBytes": 196272128,
              "phase": "after_prefill",
              "rssBytes": 823578624
            },
            {
              "at": 818009163.406883,
              "footprintBytes": 196272128,
              "phase": "generation_0",
              "rssBytes": 823578624
            },
            {
              "at": 818009172.618322,
              "footprintBytes": 199913472,
              "phase": "after_generation",
              "rssBytes": 847298560
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 46,
          "prefillMS": 7893.347447,
          "residentMB": 808,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 17113.770655,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "undated_shop",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Сходить в магазин\",\n \"timeText\": \"в 10 утра\",\n \"repeatText\": \"\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Сходить в магазин",
          "preferenceText": "без будильника",
          "repeatText": "",
          "timeText": "в 10 утра"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Span missing or repeated: в 10 утра\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.49679,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 3.301167,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 15998.510912,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": true,
          "firstTokenMS": 6214.346804,
          "fixedPromptTokens": 299,
          "generationMS": 9909.830053,
          "inputTokens": 304,
          "loadMS": 739.424894,
          "memory": [
            {
              "at": 817995388.761784,
              "footprintBytes": 8056832,
              "phase": "before_load",
              "rssBytes": 12156928
            },
            {
              "at": 817995389.668766,
              "footprintBytes": 100970496,
              "phase": "after_weights_load",
              "rssBytes": 708141056
            },
            {
              "at": 817995389.753245,
              "footprintBytes": 148566016,
              "phase": "after_context_ready",
              "rssBytes": 756166656
            },
            {
              "at": 817995389.76428,
              "footprintBytes": 148598784,
              "phase": "before_prefill",
              "rssBytes": 756289536
            },
            {
              "at": 817995394.830054,
              "footprintBytes": 187944960,
              "phase": "after_prefill",
              "rssBytes": 761315328
            },
            {
              "at": 817995394.830525,
              "footprintBytes": 187944960,
              "phase": "generation_0",
              "rssBytes": 761294848
            },
            {
              "at": 817995404.744194,
              "footprintBytes": 206364672,
              "phase": "after_generation",
              "rssBytes": 777875456
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 47,
          "prefillMS": 5065.606861,
          "residentMB": 741,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 15981.939949,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"Сходить в магазин\"\n}",
        "actual": {
          "alarm": false,
          "calendar": false,
          "precision": "none",
          "title": "Сходить в магазин"
        },
        "rawFields": {
          "actionText": "Сходить в магазин"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 1.333926,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 22.5129,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.022039
        },
        "wallMS": 12338.004077,
        "preparationMS": 32.231378,
        "promptBytes": 2101,
        "grammarBytes": 158,
        "provenance": {
          "grammarHash": "884a28898a7245970dd80499d2cb5f05bfaeba8b61d818842c3cc374c7cbfeec",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": true,
          "firstTokenMS": 9297.414455,
          "fixedPromptTokens": 496,
          "generationMS": 2991.286253,
          "inputTokens": 501,
          "loadMS": 740.040811,
          "memory": [
            {
              "at": 818009143.26621,
              "footprintBytes": 8564736,
              "phase": "before_load",
              "rssBytes": 13524992
            },
            {
              "at": 818009144.409587,
              "footprintBytes": 101937152,
              "phase": "after_weights_load",
              "rssBytes": 709894144
            },
            {
              "at": 818009144.455537,
              "footprintBytes": 149446656,
              "phase": "after_context_ready",
              "rssBytes": 757833728
            },
            {
              "at": 818009144.465146,
              "footprintBytes": 149585920,
              "phase": "before_prefill",
              "rssBytes": 758063104
            },
            {
              "at": 818009152.467375,
              "footprintBytes": 188219392,
              "phase": "after_prefill",
              "rssBytes": 795725824
            },
            {
              "at": 818009152.467424,
              "footprintBytes": 188219392,
              "phase": "generation_0",
              "rssBytes": 795725824
            },
            {
              "at": 818009155.461506,
              "footprintBytes": 197705728,
              "phase": "after_generation",
              "rssBytes": 844505088
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 15,
          "prefillMS": 8002.074296,
          "residentMB": 805,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 12195.069258,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "weekly_multiple",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Каждый понедельник и пятницу в 09:00 заниматься спортом\",\n \"timeText\": \"в 09:00\",\n \"repeatText\": \"каждый понедельник и пятницу\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Каждый понедельник и пятницу в 09:00 заниматься спортом",
          "preferenceText": "без будильника",
          "repeatText": "каждый понедельник и пятницу",
          "timeText": "в 09:00"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Span missing or repeated: без будильника\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.454318,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 4.851214,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 19484.314514,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4712.911875,
          "fixedPromptTokens": 299,
          "generationMS": 14837.208941,
          "inputTokens": 315,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995460.283485,
              "footprintBytes": 206651392,
              "phase": "before_load",
              "rssBytes": 778956800
            },
            {
              "at": 817995460.283748,
              "footprintBytes": 206651392,
              "phase": "after_context_ready",
              "rssBytes": 778956800
            },
            {
              "at": 817995460.29244,
              "footprintBytes": 206651392,
              "phase": "before_prefill",
              "rssBytes": 779059200
            },
            {
              "at": 817995464.91607,
              "footprintBytes": 205811712,
              "phase": "after_prefill",
              "rssBytes": 747622400
            },
            {
              "at": 817995464.916113,
              "footprintBytes": 205811712,
              "phase": "generation_0",
              "rssBytes": 747622400
            },
            {
              "at": 817995479.074516,
              "footprintBytes": 213323776,
              "phase": "generation_64",
              "rssBytes": 766480384
            },
            {
              "at": 817995479.756807,
              "footprintBytes": 208334848,
              "phase": "after_generation",
              "rssBytes": 780488704
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 67,
          "prefillMS": 4623.475023,
          "residentMB": 744,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 19472.827867,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"заниматься спортом\",\n \"timeText\": \"в 09:00\",\n \"repeatText\": \"Каждый понедельник и пятницу\"\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-04T06:00:00Z",
          "precision": "time",
          "recurrence": {
            "interval": 1,
            "unit": "weekdays",
            "weekdays": [
              2,
              6
            ]
          },
          "title": "Заниматься спортом"
        },
        "rawFields": {
          "actionText": "заниматься спортом",
          "repeatText": "Каждый понедельник и пятницу",
          "timeText": "в 09:00"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 1.380939,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 13.299826,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.01357
        },
        "wallMS": 17333.172012,
        "preparationMS": 8.401504,
        "promptBytes": 2101,
        "grammarBytes": 355,
        "provenance": {
          "grammarHash": "c6e275c83ec8c7e9668be6a03e7afb81f9d85c3959f67a07f505d3b39f8b4bf0",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 8064.466179,
          "fixedPromptTokens": 496,
          "generationMS": 9314.42043,
          "inputTokens": 512,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009206.578568,
              "footprintBytes": 209403904,
              "phase": "before_load",
              "rssBytes": 767131648
            },
            {
              "at": 818009206.578816,
              "footprintBytes": 209403904,
              "phase": "after_context_ready",
              "rssBytes": 767139840
            },
            {
              "at": 818009206.586226,
              "footprintBytes": 209403904,
              "phase": "before_prefill",
              "rssBytes": 767139840
            },
            {
              "at": 818009214.565122,
              "footprintBytes": 208523264,
              "phase": "after_prefill",
              "rssBytes": 735846400
            },
            {
              "at": 818009214.565165,
              "footprintBytes": 208523264,
              "phase": "generation_0",
              "rssBytes": 735846400
            },
            {
              "at": 818009223.882337,
              "footprintBytes": 211136512,
              "phase": "after_generation",
              "rssBytes": 768634880
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 45,
          "prefillMS": 7978.7486850000005,
          "residentMB": 733,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 17303.522526,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    },
    {
      "testID": "weekly_sunday_noon",
      "from": "spans-v2",
      "to": "spans-v3",
      "transition": "IMPROVED",
      "notComparableReason": null,
      "before": {
        "nativeCallStarted": null,
        "nativeInferenceCompleted": true,
        "classification": "FALSE_REJECTION",
        "rawJSON": "{\n \"actionText\": \"Каждое воскресенье в 12:00 позвонить маме\",\n \"timeText\": \"в 12:00\",\n \"repeatText\": \"каждое воскресенье\",\n \"preferenceText\": \"без будильника\"\n}",
        "actual": null,
        "rawFields": {
          "actionText": "Каждое воскресенье в 12:00 позвонить маме",
          "preferenceText": "без будильника",
          "repeatText": "каждое воскресенье",
          "timeText": "в 12:00"
        },
        "errorCode": "span_ungrounded",
        "error": "ContractError(code: \"span_ungrounded\", detail: \"Span missing or repeated: без будильника\")",
        "differences": [
          "Expected draft; rejected with span_ungrounded"
        ],
        "trace": {
          "decodeMS": 0.673824,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 5.686077,
          "schemaValid": true,
          "stage": "grounding"
        },
        "wallMS": 19693.562267,
        "preparationMS": null,
        "promptBytes": null,
        "grammarBytes": null,
        "provenance": null,
        "runID": "2026-12-03T12-56-28Z-04BA544E",
        "metrics": {
          "availableTextTokens": 1237,
          "coldStart": false,
          "firstTokenMS": 4938.965535,
          "fixedPromptTokens": 299,
          "generationMS": 14808.30423,
          "inputTokens": 317,
          "loadMS": 0,
          "memory": [
            {
              "at": 817995440.587995,
              "footprintBytes": 206430208,
              "phase": "before_load",
              "rssBytes": 779096064
            },
            {
              "at": 817995440.588393,
              "footprintBytes": 206430208,
              "phase": "after_context_ready",
              "rssBytes": 779096064
            },
            {
              "at": 817995440.594876,
              "footprintBytes": 206430208,
              "phase": "before_prefill",
              "rssBytes": 779186176
            },
            {
              "at": 817995445.456896,
              "footprintBytes": 205606912,
              "phase": "after_prefill",
              "rssBytes": 758689792
            },
            {
              "at": 817995445.456942,
              "footprintBytes": 205606912,
              "phase": "generation_0",
              "rssBytes": 758689792
            },
            {
              "at": 817995459.505577,
              "footprintBytes": 210169856,
              "phase": "generation_64",
              "rssBytes": 766185472
            },
            {
              "at": 817995460.268795,
              "footprintBytes": 208207872,
              "phase": "after_generation",
              "rssBytes": 780509184
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 67,
          "prefillMS": 4861.861149,
          "residentMB": 744,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 242,
          "termination": "eog",
          "totalMS": 19680.315335,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "saved"
      },
      "after": {
        "nativeCallStarted": true,
        "nativeInferenceCompleted": true,
        "classification": "PASS",
        "rawJSON": "{\n \"actionText\": \"Позвонить маме\",\n \"timeText\": \"в 12:00\",\n \"repeatText\": \"Каждое воскресенье\"\n}",
        "actual": {
          "alarm": true,
          "calendar": true,
          "date": "2026-12-06T09:00:00Z",
          "precision": "time",
          "recurrence": {
            "interval": 1,
            "unit": "weekdays",
            "weekdays": [
              1
            ]
          },
          "title": "Позвонить маме"
        },
        "rawFields": {
          "actionText": "Позвонить маме",
          "repeatText": "Каждое воскресенье",
          "timeText": "в 12:00"
        },
        "errorCode": null,
        "error": null,
        "differences": [],
        "trace": {
          "decodeMS": 0.282104,
          "jsonValid": true,
          "normalizations": [],
          "parserUnsupported": false,
          "resolveMS": 14.48509,
          "schemaValid": true,
          "spansGrounded": true,
          "stage": "validate",
          "validationMS": 0.014487
        },
        "wallMS": 16952.164052,
        "preparationMS": 8.290491,
        "promptBytes": 2101,
        "grammarBytes": 337,
        "provenance": {
          "grammarHash": "5ca94271bab1ac378bc016efee4781e04b46e0afdfb6c8eefb66ba50d95ef3c2",
          "grammarVersion": "spans-v3-gbnf",
          "promptHash": "2b5836bac89f9f2be113ba039385f0940234eacf0eb95ec5b8ef57ace5e8229a",
          "promptVersion": "spans-v3",
          "resolverSourceHashes": {
            "Nudge/AlarmSound.swift": "c0518c49f341df4b76e646010ed982eaf33577829baa173c611ce10e1c9ed6e8",
            "Nudge/LLMDiagnostics.swift": "227805d0e9c1b6d04a09e0d2061968255f19f2843989919657d7e6f0ca8043de",
            "Nudge/LLMReminderIntent.swift": "fb3d31a7486ea5e2939f6b93cfd5a1b8a0bec34661a971514d82a011dfc2754d",
            "Nudge/LlamaRuntime.swift": "dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b",
            "Nudge/RecurrenceRule.swift": "67bcc6ea3f5c5209fc4c00099b6adc9a0ebe5baa7705c01ddf7c1294615e7d36",
            "Nudge/ReminderInterpreter.swift": "a4a75bed3f2cce2229777a14276a13764f0c71dc16aef0903871c7aea2854dc9",
            "Nudge/TaskDateRules.swift": "93d206fb383ae9d9fbffcdeed791ff23b147a6600c5d5f696abc825166bffff0",
            "experiments/llm-lab/Sources/Contracts/ContractCore.swift": "64ad60487993384c310c559448afda9c8d3c068150c193fbb62fc1d8aa0426b5",
            "experiments/llm-lab/Sources/Contracts/FlatContract.swift": "b3cd3d4f2401caff7d63fd2b5f3a1de00879d27a2f35c113d42c729ec82637a7",
            "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
            "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
            "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
          },
          "sourceCommit": "d5c5165720f35491f233b4be50ce8f27f12b4e6a"
        },
        "runID": "2026-12-03T16-45-43Z-2ABCE849",
        "metrics": {
          "availableTextTokens": 1040,
          "coldStart": false,
          "firstTokenMS": 8475.200893,
          "fixedPromptTokens": 496,
          "generationMS": 8522.069268,
          "inputTokens": 514,
          "loadMS": 0,
          "memory": [
            {
              "at": 818009189.623723,
              "footprintBytes": 203513856,
              "phase": "before_load",
              "rssBytes": 788566016
            },
            {
              "at": 818009189.62396,
              "footprintBytes": 203513856,
              "phase": "after_context_ready",
              "rssBytes": 788566016
            },
            {
              "at": 818009189.649969,
              "footprintBytes": 203513856,
              "phase": "before_prefill",
              "rssBytes": 796319744
            },
            {
              "at": 818009198.021422,
              "footprintBytes": 206348288,
              "phase": "after_prefill",
              "rssBytes": 733274112
            },
            {
              "at": 818009198.021465,
              "footprintBytes": 206348288,
              "phase": "generation_0",
              "rssBytes": 733274112
            },
            {
              "at": 818009206.546468,
              "footprintBytes": 210952192,
              "phase": "after_generation",
              "rssBytes": 768638976
            }
          ],
          "memoryWarningCount": 0,
          "modelRetained": true,
          "nativeStatus": 0,
          "outputTokens": 44,
          "prefillMS": 8371.296126,
          "residentMB": 752,
          "runtimeState": "idle",
          "sampler": "greedy",
          "stage": "generation",
          "systemTokens": 439,
          "termination": "eog",
          "totalMS": 16922.502996,
          "warnings": []
        },
        "scheduleType": null,
        "evidenceOrigin": "new"
      }
    }
  ],
  "provenance": {
    "policy": "history",
    "sameCode": false,
    "allowedSourceDrift": {
      "experiments/llm-lab/Sources/Contracts/SourceGrammarHints.swift": [
        null,
        null,
        null,
        "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47",
        "f19f7acbe50ad2f30868bba3f722190afb0f50cf8c778e65634b5c4e6002cb47"
      ],
      "experiments/llm-lab/Sources/Contracts/TemporalSpansContract.swift": [
        "e417c4a287e4ceb5d93ac8da5582611cd62c6ea28b3277098cbc875e50d77252",
        "e417c4a287e4ceb5d93ac8da5582611cd62c6ea28b3277098cbc875e50d77252",
        "e417c4a287e4ceb5d93ac8da5582611cd62c6ea28b3277098cbc875e50d77252",
        "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7",
        "7c6b16cc9a7363819a7496f28876dec74280c2bd2fa49e37adce7ec1aefa4ac7"
      ],
      "experiments/llm-lab/Sources/Contracts/TypedScheduleContract.swift": [
        "7d45cfb22a431368d5e8b8a793c45ed5c3a6285c79b9d807020ca71e57147354",
        "7d45cfb22a431368d5e8b8a793c45ed5c3a6285c79b9d807020ca71e57147354",
        "7d45cfb22a431368d5e8b8a793c45ed5c3a6285c79b9d807020ca71e57147354",
        "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe",
        "e04e011dc458c201c87260d19d285abd7a8ee80c427e35f97a9623ebeb1dacbe"
      ],
      "experiments/llm-lab/Sources/LLMLab/Comparison.swift": [
        "897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5",
        "897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5",
        "897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5",
        "62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c",
        "62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c"
      ],
      "experiments/llm-lab/Sources/LLMLab/GrammarValidation.swift": [
        null,
        null,
        null,
        "ac5d617e08c3fe1136163cb30c94674d2b08d23c82c7eefc130e1111ec5bb54a",
        "ac5d617e08c3fe1136163cb30c94674d2b08d23c82c7eefc130e1111ec5bb54a"
      ],
      "experiments/llm-lab/Sources/LLMLab/Main.swift": [
        "0e372d2daba51d2a538d8705afd5be64cc1830446fb441865c3b407f5e03f8b6",
        "0e372d2daba51d2a538d8705afd5be64cc1830446fb441865c3b407f5e03f8b6",
        "0e372d2daba51d2a538d8705afd5be64cc1830446fb441865c3b407f5e03f8b6",
        "670ab00c676648f0276034440ebbe0d06e16c636d1b69306cd2682f9d1fae43f",
        "670ab00c676648f0276034440ebbe0d06e16c636d1b69306cd2682f9d1fae43f"
      ],
      "experiments/llm-lab/Sources/LLMLab/Report.swift": [
        "27d345ec2d6a4536518b4a5dcb0bf6a49c5958cd7fc492d735144afb4a39195a",
        "27d345ec2d6a4536518b4a5dcb0bf6a49c5958cd7fc492d735144afb4a39195a",
        "27d345ec2d6a4536518b4a5dcb0bf6a49c5958cd7fc492d735144afb4a39195a",
        "0c0dec41cd37d3f1e6b2363b5830287d1d51cde361676dbd7a106f3e6698e2ef",
        "0c0dec41cd37d3f1e6b2363b5830287d1d51cde361676dbd7a106f3e6698e2ef"
      ],
      "experiments/llm-lab/Sources/LLMLab/RequestCapture.swift": [
        null,
        null,
        null,
        "de4e4086459f83f4ab4bedf0839f5c6dc5af5181cad2c186191785d154ca9167",
        "de4e4086459f83f4ab4bedf0839f5c6dc5af5181cad2c186191785d154ca9167"
      ],
      "experiments/llm-lab/Tests/ContractTests.swift": [
        "8b299ff1ce63d5c31e9cc2de4b81a5641297cfa39516678ffd176b37c73971d0",
        "8b299ff1ce63d5c31e9cc2de4b81a5641297cfa39516678ffd176b37c73971d0",
        "8b299ff1ce63d5c31e9cc2de4b81a5641297cfa39516678ffd176b37c73971d0",
        "6058a1704b1a1e553c9347471c0d47bb82d5415cd0e3aea3ceb30f6183ca05b9",
        "6058a1704b1a1e553c9347471c0d47bb82d5415cd0e3aea3ceb30f6183ca05b9"
      ],
      "experiments/llm-lab/Tests/GenerationTests.swift": [
        null,
        null,
        null,
        "57a4a6567772e0c41594273930f02ccc6e00114db112a715fdb87a27fa3717a1",
        "57a4a6567772e0c41594273930f02ccc6e00114db112a715fdb87a27fa3717a1"
      ],
      "experiments/llm-lab/Tests/SelfTests.swift": [
        "90b2baf92e7cf6ee76f645e1f7ed44efe90fcda741ca788ff8b60dd3edc08876",
        "90b2baf92e7cf6ee76f645e1f7ed44efe90fcda741ca788ff8b60dd3edc08876",
        "90b2baf92e7cf6ee76f645e1f7ed44efe90fcda741ca788ff8b60dd3edc08876",
        "0a2f0eb056908cbf375ffe194e5a0b072549333137042773957d48972a77b81a",
        "0a2f0eb056908cbf375ffe194e5a0b072549333137042773957d48972a77b81a"
      ],
      "experiments/llm-lab/build.py": [
        "8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f",
        "8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f",
        "8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f",
        "677141e687852a44d2c644d607afcee4e5ace793b4c1d8ea4141c55d20a58152",
        "677141e687852a44d2c644d607afcee4e5ace793b4c1d8ea4141c55d20a58152"
      ]
    },
    "notes": [
      "Legacy configuration derived from audited build.py 8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f and LlamaRuntime.swift dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b at pinned git 2e0c0de; exact prompt/grammar hashes and sourceCommit unavailable unless separately reconstructed.",
      "Legacy CPU adapter SHA256 5ae5875b3f4424196caee6b98c024c230d6d02534252dfb9c480cab7cfcefb02 reconstructed from 2e0c0de:LlamaRuntime.swift using the exact audited build.py simulator-to-macOS CPU substitution; original manifest remains untouched.",
      "Comparison.swift 897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5 has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.",
      "Legacy configuration derived from audited build.py 8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f and LlamaRuntime.swift dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b at pinned git 2e0c0de; exact prompt/grammar hashes and sourceCommit unavailable unless separately reconstructed.",
      "Legacy CPU adapter SHA256 5ae5875b3f4424196caee6b98c024c230d6d02534252dfb9c480cab7cfcefb02 reconstructed from 2e0c0de:LlamaRuntime.swift using the exact audited build.py simulator-to-macOS CPU substitution; original manifest remains untouched.",
      "Comparison.swift 897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5 has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.",
      "Legacy configuration derived from audited build.py 8375d4a5732296462cecff12d468f779845e568b0863b9db6cb5689001de6c2f and LlamaRuntime.swift dd09c988add05f66061c909f857780c47f9bdcde2cd176e4ed3decf57b29884b at pinned git 2e0c0de; exact prompt/grammar hashes and sourceCommit unavailable unless separately reconstructed.",
      "Legacy CPU adapter SHA256 5ae5875b3f4424196caee6b98c024c230d6d02534252dfb9c480cab7cfcefb02 reconstructed from 2e0c0de:LlamaRuntime.swift using the exact audited build.py simulator-to-macOS CPU substitution; original manifest remains untouched.",
      "Comparison.swift 897db290acb0c659d5b399ad4fc16013be87bb3a2fa8e919ef5cf59de91a05f5 has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.",
      "Comparison.swift 62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ.",
      "Comparison.swift 62046d1a2998ca78e899e61aa8b10165b2bb75665e8af9633de7f8564e3f520c has audited unchanged evaluate/classification prefix d99fbd7a5d34e55aa3f738632b9732845c2b09028b1e3ad4da900d37820949cb at pinned git 41d410c/2e0c0de; only descriptive diagnostic categories differ."
    ],
    "missingExactArtifacts": "Legacy exact prompt/grammar hashes remain unavailable where absent."
  }
}
```

- Causal Swift corrections/harm require independently annotated raw semantic intent; unavailable, never inferred from PASS.
- Grounded spans are source-consistent annotations, not proof of correct model role classification.
- Flat production diagnostics combine semantic resolution and validation; split timings unavailable for control.

## Divergent cases

### every_five_minutes

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 2026-12-01T09:00:00Z")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверять прибор, actual=Проверить прибор

### relative_45

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Проверить духовку, actual=Через 45 минут проверить духовку

### speech_spaced_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить Кире, actual=Напомни завтра в 12:00 позвонить Кире

### tomorrow_alarm_off

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "source_temporal_omitted", detail: "Invented or omitted condition class")

- spans-v3: PASS; draft differs

- typed-v3: PASS; draft differs

### tomorrow_milk_late_clock

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Empty span")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Action differs from source after span removal")

- typed-v3: WRONG_ACCEPTANCE; title: expected=Купить молока, actual=Напомни мне завтра купить молока в 10 утра

### undated_shop

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: в 10 утра")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: PASS; draft differs

### weekly_multiple

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Заниматься спортом, actual=Каждый понедельник и пятницу в 09:00 заниматься спортом

### weekly_sunday_noon

- flat-0.6.0.6: PASS; draft differs

- spans-v2: FALSE_REJECTION; ContractError(code: "span_ungrounded", detail: "Span missing or repeated: без будильника")

- typed-v2: FALSE_REJECTION; ContractError(code: "parameters_conflict", detail: "Preferences omitted, invented or inconsistent with source")

- spans-v3: PASS; draft differs

- typed-v3: WRONG_ACCEPTANCE; title: expected=Позвонить маме, actual=Каждое воскресенье в 12:00 позвонить маме

## Error attribution

Decode failures belong to model/schema output. Grounding failures belong to extraction. Parser unsupported is a Swift coverage limit; field mismatches remain visible without automatically attributing them to either stage.

```json
{
  "flat-0.6.0.6": {
    "errorCodes": {},
    "fieldDifferences": {},
    "errorCategories": {}
  },
  "typed-v2": {
    "errorCodes": {
      "parameters_conflict": 7,
      "source_temporal_omitted": 1
    },
    "fieldDifferences": {
      "Expected draft; rejected with parameters_conflict": 7,
      "Expected draft; rejected with source_temporal_omitted": 1
    },
    "errorCategories": {
      "parameter_conflict": 7,
      "semantic_processing": 1
    }
  },
  "typed-v3": {
    "errorCodes": {},
    "fieldDifferences": {
      "title": 6
    },
    "errorCategories": {
      "title": 6
    }
  },
  "spans-v2": {
    "errorCodes": {
      "span_ungrounded": 8
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 8
    },
    "errorCategories": {
      "semantic_processing": 8
    }
  },
  "spans-v3": {
    "errorCodes": {
      "span_ungrounded": 2
    },
    "fieldDifferences": {
      "Expected draft; rejected with span_ungrounded": 2
    },
    "errorCategories": {
      "semantic_processing": 2
    }
  }
}
```
