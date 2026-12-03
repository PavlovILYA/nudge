# Reconstructed legacy v2 request metadata

These 24 JSON files reconstruct the system, user and dynamic GBNF strings for the original eight smoke cases across Flat, Typed and Spans at source commit `2e0c0de6c2d1a097d8a9cd3ed7117c69307d2b75`. They are historical metadata reconstructed after the v2 runs, not contemporaneously captured requests, new inference results, or a new evaluation. No GGUF was loaded and no inference was performed.

Each `<contract>/<caseID>.json` contains exactly `system`, `user`, and `grammar`. `request-hashes.json` gives SHA256 digests of each string's UTF-8 bytes and of the complete request JSON file bytes. Decoding the JSON restores the exact strings; JSON formatting is not part of the engine request. The user envelope uses the original sorted-key JSONEncoder configuration, fixed context, and production transcript normalization. Dynamic grammars are produced by the actual old contracts.

`provenance.json` records source SHA, exporter helper hash, modified harness hash, and a per-source equality proof against each of the three measured v2 native `build-info.json` manifests. All 12 production/domain/contract/Dataset sources checked match each measured manifest. `exporter-build-info.json` records the separate fixture-mode reconstruction build.

The ignored detached worktree is `build/llm-lab/replay-v2`. Only its `experiments/llm-lab/Sources/LLMLab/Main.swift` was replaced with `exporter-main.swift`, retained here as reconstruction evidence. The helper loads the old regression dataset and old smoke selection, invokes `labContract`, `item.context()`, the production normalizer and `.grammar`, and serializes the requests. Other source code remains at the pinned old commit. No old report file was changed, and neither the worktree nor the binary belongs in Git.

Reproduction from the repository root, using an isolated worktree with the helper installed:

```sh
git check-ignore build/llm-lab/replay-v2
git worktree add --detach build/llm-lab/replay-v2 2e0c0de
cp experiments/llm-lab/Reports/contract-comparison-v3/legacy-v2-requests/exporter-main.swift \
  build/llm-lab/replay-v2/experiments/llm-lab/Sources/LLMLab/Main.swift
```

Then from that worktree, set `LLM_LAB_REPLAY_OUTPUT` to an absolute output directory and run `./experiments/llm-lab/lab --mode fixture`. The original build script compiles production core and contract sources with platform adapters; the replacement main only exports metadata. The helper does not call model verification, loading, generation, or runtime unloading.
