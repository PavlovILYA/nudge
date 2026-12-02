# Pinned local inference runtime

The runtime is official [ggml-org/llama.cpp b12894](https://github.com/ggml-org/llama.cpp/tree/ba16f3f8c9ba560657c211d507039c3856d38d05), commit `ba16f3f8c9ba560657c211d507039c3856d38d05`, MIT licensed. Its [qwen35 implementation](https://github.com/ggml-org/llama.cpp/blob/ba16f3f8c9ba560657c211d507039c3856d38d05/src/models/qwen35.cpp) supports Qwen3.5's hybrid full attention and gated delta net layers. This is not the earlier Qwen3 architecture.

The official release asset `llama-b12894-xcframework.zip` was downloaded and verified: 75,164,510 bytes, SHA256 `376ab58d60eb5aeaedf0903bde28f310f0ce8b09de04443c831b2a6ddcd830c1`. Its Info.plist contains **only iOS arm64 device and macOS universal slices**, so it cannot satisfy simulator builds. Instead, `scripts/build-llama.sh` builds device and universal simulator slices using the pinned upstream `build-xcframework.sh ios-device ios-sim`. It enables Metal and embeds the Metal library. The source archive was downloaded and verified: SHA256 `8df3a9f657b8bbc7f3e90b27f60ebb553e7b398ecdec435a9153ef01caf2d5df`. The minimum upstream iOS version is 16.4; simulator execution explicitly uses CPU. Run the script before opening the Xcode project for the first time. Generated binaries and source remain under ignored `build/`. The resulting dynamic framework must be linked and embedded with code signing on copy.

The imported Swift module is `llama`. Xcode references `build/llama/llama.xcframework` directly. The release headers were compared byte-for-byte to pinned `include/llama.h`. Native calls use model/context load/free, the extended batch API (`llama_batch_ext_*` and `llama_process`), tokenization, memory reset, and grammar-constrained sampling. Deprecated `llama_decode` and `llama_batch_get_one` are unnecessary. `llama_sampler_sample` already calls `llama_sampler_accept`; accepting twice breaks grammar state.

The build script installs official Kitware **CMake 4.1.3**, satisfying upstream's CMake 3.28 minimum, into ignored `build/tools/cmake-4.1.3-macos-universal/` and prepends its `CMake.app/Contents/bin` to PATH. The pinned [macOS universal archive](https://github.com/Kitware/CMake/releases/download/v4.1.3/cmake-4.1.3-macos-universal.tar.gz) has SHA256 `c49928ef376f563214902d0a9b5de619febc7d3cef9a42b8ce8e208911d3e50b`, verified against Kitware's [official SHA256 manifest](https://github.com/Kitware/CMake/releases/download/v4.1.3/cmake-4.1.3-SHA-256.txt). The archive checksum is checked before extraction; no Homebrew install or floating tool version is used. Cache both `build/llama` and `build/tools` to reuse the native framework and build tool. The native framework's cache marker includes the CMake version and checksum.

The actor retains a model/context between requests, resets both recurrent and attention memory per request, and serializes all native use on its own executor. Context is 2048 tokens, prompt at most 1536 tokens, generation at most 512 tokens, batch/microbatch 64, one sequence, four CPU threads. There is a 60-second cooperative deadline and cancellation checks between native calls. A single native call, including cold loading, can exceed the deadline before the next check; Metal has no public equivalent of the CPU abort callback. iPhone 13 performance and memory require physical-device validation; compilation does not establish usability on that device.

## Model

- Repository: [`bartowski/Qwen_Qwen3.5-0.8B-GGUF`](https://huggingface.co/bartowski/Qwen_Qwen3.5-0.8B-GGUF/tree/f36b1ea49a332ede8fe5f389bbf5b3575ef71f48)
- Revision: `f36b1ea49a332ede8fe5f389bbf5b3575ef71f48`
- File: `Qwen_Qwen3.5-0.8B-Q4_K_M.gguf`
- Download: `https://huggingface.co/bartowski/Qwen_Qwen3.5-0.8B-GGUF/resolve/f36b1ea49a332ede8fe5f389bbf5b3575ef71f48/Qwen_Qwen3.5-0.8B-Q4_K_M.gguf`
- Size: `579615840` bytes
- SHA256 / Hugging Face LFS digest: `fb044e93939a70469c905781334f5de1e6c8b608ced6cbc8c9249bd4127d9526`
- [Apache 2.0 license, pinned upstream revision](https://huggingface.co/Qwen/Qwen3.5-0.8B/blob/2fc06364715b967f1860aea9cf38778875588b17/LICENSE)

This is the quantized instruction-tuned 0.8B model, rather than the base model. The Hugging Face API provides the byte size and LFS SHA256; the large model has not been downloaded during source implementation. Download it on explicit user action into application support, verify size and checksum before rename, exclude it from backups, and keep it outside the repository and IPA. No server, Python runtime, Ollama or vision projector is needed for text-only inference. Although its base model supports images, loading the text GGUF alone does not provide image inference.

## Chat and output

The [pinned official chat template](https://huggingface.co/Qwen/Qwen3.5-0.8B/blob/2fc06364715b967f1860aea9cf38778875588b17/chat_template.jinja) wraps system/user text in ChatML and appends the following generation prefix with `enable_thinking=false`:

```text
<|im_start|>assistant
<think>

</think>

```

The C `llama_chat_apply_template` function does not evaluate arbitrary Jinja or accept `enable_thinking`. At this pin it recognizes the model template as plain ChatML, omitting the closed thinking prefix. `LlamaRuntime` renders the restricted system/user text case directly, including that exact suffix. Tokenization enables special token parsing so the ChatML delimiters are recognized. A strict GBNF sampler is active from the first output token, after the closed thinking block; application JSON decoding and validation still determine whether the generated result is usable. Token bytes are collected before UTF-8 decoding so a Cyrillic character split across tokens survives correctly. No prompt, output or model path is logged; only cold load, first token and total durations are logged.

## 0.6.0.2 findings and controlled experiments

**Proven by source inspection/regression:** 0.6.0.1 accepted `temporal:none` without cross-checking unambiguous date/time evidence, so a valid JSON object could silently lose the deadline. It also collapsed empty/long title, model `issues` and several field conflicts into `clarify`. Deterministic fixtures reproduce and cover these defects. The original iPhone generations were not retained, so their exact field values and failure path remain unknown.

**Contract/prompt:** required keys are now just `title` and `temporal`. Remaining known keys are optional in a fixed GBNF order; explicit nulls from old full JSON are still accepted, unknown keys/types/enums are not. Omitted alarm/calendar remain nil, never false. Seven complete sparse examples are tested through the real Swift decoder/resolver. This removes null-field output overhead; it is a hypothesis about small-model quality/performance, not a measured improvement. `issues` remains a rejection with the actual issue codes visible in private diagnostics; we do not silently ignore it. An explicit alarm-only request can use «Будильник» rather than treating missing separate task text as an error.

**Sampler comparison:** greedy is the patch default; temperature 0.6 remains selectable under Developer diagnostics. The same template, model, context/batch/threads, token/deadline limits and prompt are used in both modes. This enables an A/B comparison on the device; no claim that greedy is generally optimal. The current [official Qwen model card](https://huggingface.co/Qwen/Qwen3.5-0.8B#best-practices) recommends sampling for general tasks, not specifically this constrained extraction workload. The pinned non-thinking ChatML suffix was rechecked; it is unchanged. We do not add `/nothink`, thinking tokens, top-k/penalty changes or a new runtime.

**Semantics:** the rule parser supplies only confident positive temporal/opt-out evidence. A missed or ambiguous rule parse never blocks a valid model result. A simple weekly-day clause is normalized into a single weekday clause solely for that check. No parameters are silently replaced. Detected omissions/conflicts require a retry or explicit manual entry. This heuristic is intentionally bounded; it is not proof of semantic equivalence for arbitrary Russian text.

**Latency investigation:** likely contributors are cold file/context loading, prompt prefill, sequential output tokens and device memory/Metal bandwidth. The sparse response can reduce output tokens, while examples enlarge prefill; the new report separates those costs. Resident memory is the maximum of a few process RSS samples, not peak memory or Metal-only allocations. First-token latency includes loading/prefill, generation time excludes prefill; total runtime includes both. JSON decode and validation are separate monotonic measurements. Limits remain context 2048 / prompt 1536 / output 512 / batch 64 / threads 4 / cooperative 60 seconds. EOG is still required; an output-limit/timeout error retains partial output only in private memory. Native return status is recorded without assuming every decode failure means OOM. Context allocation failure and an observed iOS memory warning have separate diagnostics; jetsam cannot be reliably caught.

No full phrase/JSON is written to OSLog, disk or a server. Latest report/JSON are memory-only; displaying JSON and copying a report require explicit actions, with a privacy warning before copying. The native dependency, Metal configuration, GGUF integrity and download behavior are unchanged. Actual Qwen output and performance must be collected on iPhone; fixed JSON tests and native header/grammar checks do not replace that experiment.

## 0.6.0.3 — fewer generated decisions, native token measurement

Generated JSON now requires only `title`. Swift derives temporal precision from date/clock/relative components; the old `temporal` discriminator remains readable for old diagnostics/fixtures. A legacy day+clock can normalize to timed only when positive source evidence supports that clock. Selected-day unit/interval inference requires unambiguous spoken weekdays, validates Foundation numbering, and derives the first date from the entire weekday set. A wrong weekday is an error. Explicit unspoken Alarm/Calendar overrides and unrequested recurrence are rejected. Per-request GBNF omits preference fields with no explicit source override, constrains known overrides to their stated boolean, and omits recurrence fields when the source has no recognized recurrence cue. The decoder still reads legacy full/null-valued JSON; the prompt requests omission rather than nulls. Sparse input is not a license to invent absent values.

The original iPhone legacy day+clock and missing weekly fields are regression fixtures. The incorrect Monday-as-Sunday/false-alarm fixture is intentionally rejected. Complete-command titles are cleaned only using recognized source spans; arbitrary concise model titles are retained. The unnamed-alarm command has a bounded title cleanup. No broad NLP replacement or new scheduling system was introduced. The recurrence cue/override vocabulary is deliberately limited: unsupported phrasing can require manual clarification rather than silently changing a task.

Actual GGUF `579615840` bytes was downloaded for the explicitly requested native experiment and verified against `fb044e93939a70469c905781334f5de1e6c8b608ced6cbc8c9249bd4127d9526`. It stays under ignored `build/llm-research/`, outside Git/IPA. Real **llama_tokenize**, using this model's vocabulary, measured final prompt `derived-time-v3-final`: **552 system tokens**, **609** with empty source plus sorted-key JSON context (`2026-12-02T09:00:00Z`, `Europe/Moscow`, `ru_RU`) and the exact non-thinking ChatML wrapper. Reserve is **927** before the 1536 limit. A repeated-word native boundary fixture measured exactly **1536** and the next word **1537**. The production runtime performs complete prompt tokenization before prefill, reports system/fixed/total counts and rejects over-budget input; it never slices the source. Different device context can change the reserve.

Reproduce the vocabulary-only measurement on a Mac with the pinned macOS framework slice (no automatic download; `MODEL` must be a verified GGUF):

```sh
swiftc -swift-version 6 -strict-concurrency=complete -parse-as-library \
  -F "$SLICE" -framework llama -Xlinker -rpath -Xlinker "$SLICE" \
  scripts/check-llm-token-budget.swift -o /tmp/check-llm-token-budget
/tmp/check-llm-token-budget "$MODEL" Nudge/LLMReminderIntent.swift
```

A native **Mac CPU-only** experiment runs the ten synthetic acceptance phrases with the same pinned runtime/model, greedy, fixed date/context, normal prompt/grammar, and complete Swift validation. It is not a measurement of iPhone Metal speed/quality. Preliminary variants reproduced false Alarm overrides, invented clocks and unrequested monthly recurrence; new guards reject those rather than hiding them behind fallback. Initial results from the final variant also show that a simple undated phrase can still produce inconsistent temporal fields. Thus this patch establishes safer acceptance and useful evidence, not perfect Qwen accuracy. Raw synthetic fixture outputs stay under ignored build research, not in application logs or the IPA. No private spoken audio is stored.

Diagnostics now use a per-attempt ID, wall-clock start/end, terminal status, explicit JSON attempt ID/current flag and normalization notes. The selected JSON/report is copied as a value snapshot. JSON viewing is a navigation push in Settings, removing the nested sheet attached to a lazy Form section; physical verification of the reported dismissal remains necessary. Analysis claims its revision synchronously, and a cancelled/old task is rejected before it can mutate that revision. Memory warnings cancel/report only active analysis and retain that attempt's identity; jetsam is still not catchable. No model/runtime version, context limit, Metal setting, Apple Speech resource, SwiftData schema or AlarmKit lifecycle changed.

Final native fixture run (Intel Mac, CPU-only, fixed 2026-12-01 12:00 Moscow context): **8 of 10 generated outputs were accepted**, with the expected date/recurrence/Alarm fields on inspection. Both tomorrow word orders, 20:00 alarm, relative 45 minutes, Tuesday, Monday, every five minutes and explicit alarm-off completed. «Сходить в магазин» and «3 декабря купить молока» emitted incompatible zero-valued temporal components and were **rejected**. Do not interpret that rejection as correct extraction or general accuracy of 80%; it is a single synthetic run, not an iPhone benchmark. Earlier exploratory prompt/grammar variants also exposed invented recurrence; those outputs motivated the bounds now enforced. These two failure modes remain known model-quality limitations for physical retesting. No automatic fallback disguised them.
