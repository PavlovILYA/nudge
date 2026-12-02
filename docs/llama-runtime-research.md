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
