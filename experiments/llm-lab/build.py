#!/usr/bin/env python3
"""Compile original core files; generate ONLY platform adapters in ignored build storage."""
import hashlib
import fcntl
import json
import os
from pathlib import Path
import platform
import subprocess
import sys

def fail(message):
    print(message, file=sys.stderr)
    sys.exit(2)

lab = Path(__file__).resolve().parent
repo = lab.parent.parent
control = json.loads((lab / 'control.lock.json').read_text())
for path, expected in control['sources'].items():
    if hashlib.sha256((repo / path).read_bytes()).hexdigest() != expected:
        fail('Frozen Flat control/oracle changed: ' + path + '; version a new experiment explicitly.')
native = '--mode' in sys.argv and sys.argv[sys.argv.index('--mode') + 1:][:1] == ['native']
mode = 'native' if native else 'fixture'
build = repo / 'build/llm-lab' / mode
build.mkdir(parents=True, exist_ok=True)
# Concurrent CLI starts must not rewrite compiler inputs in the shared cache.
# CLOEXEC releases this lock when Python execs the completed Swift executable.
build_lock = (build / 'build.lock').open('w')
fcntl.flock(build_lock, fcntl.LOCK_EX)
core = [repo / 'Nudge' / name for name in ['LLMReminderIntent.swift', 'ReminderInterpreter.swift', 'RecurrenceRule.swift', 'TaskDateRules.swift']]
inputs = core + [repo / 'Nudge' / name for name in ['LLMDiagnostics.swift', 'AlarmSound.swift', 'LlamaRuntime.swift']]
contracts = sorted((lab / 'Sources/Contracts').glob('*.swift'))
inputs += contracts + sorted((lab / 'Sources/LLMLab').glob('*.swift')) + sorted((lab / 'Tests').glob('*.swift')) + [Path(__file__), lab / 'runtime.lock.json', lab / 'models.lock.json', lab / 'control.lock.json']
compiler = subprocess.check_output(['swiftc', '--version'], text=True, stderr=subprocess.STDOUT).strip()
manifest = {'mode': mode, 'compiler': compiler, 'architecture': platform.machine(), 'sources': {str(p.relative_to(repo)): hashlib.sha256(p.read_bytes()).hexdigest() for p in inputs}}
# Git identity is recorded per invocation; only source/config inputs determine dirty.
source_commit = subprocess.check_output(['git', 'rev-parse', 'HEAD'], cwd=repo, text=True).strip()
input_paths = [str(p.relative_to(repo)) for p in inputs]
source_dirty = bool(subprocess.check_output(['git', 'status', '--porcelain', '--untracked-files=all', '--'] + input_paths, cwd=repo, text=True).strip())
scoring_source = (lab / 'Sources/LLMLab/Comparison.swift').read_bytes().split(b'\n/// Descriptive failure categories')[0]
manifest['scoringSHA256'] = hashlib.sha256(scoring_source).hexdigest()
manifest.update(sourceCommit=source_commit, sourceDirty=source_dirty,
                inferenceConfig=dict(cpu=True, sampling='greedy', context=2048, input=1536, output=512, batch=64, microbatch=64, threads=4),
                adapterVersion='mac-cpu-v1')
runtime_source = (repo / 'Nudge/LlamaRuntime.swift').read_text()
adapter_needle = '#if targetEnvironment(simulator)\n            parameters.n_gpu_layers = 0'
if runtime_source.count(adapter_needle) != 1:
    fail('Runtime offload boundary changed; audit Mac CPU adapter.')
def mac_runtime(source):
    size_guard = '(attributes[.size] as? NSNumber)?.int64Value == 579_615_840'
    if source.count(size_guard) != 1: fail('Production model-size boundary changed; audit lab adapter.')
    sizes = [m['size'] for m in json.loads((lab/'models.lock.json').read_text())['models']]
    return source.replace(adapter_needle, '#if os(macOS)\n            parameters.n_gpu_layers = 0').replace(size_guard, '[' + ','.join(map(str,sizes)) + '].contains((attributes[.size] as? NSNumber)?.int64Value ?? -1)')
manifest['runtimeAdapterSHA256'] = hashlib.sha256(mac_runtime(runtime_source).encode()).hexdigest()

flags = []
if native:
    pin = json.loads((lab / 'runtime.lock.json').read_text())
    default = repo / 'build/llm-lab/vendor/build-apple/llama.xcframework/macos-arm64_x86_64'
    framework = Path(os.environ.get('LLAMA_FRAMEWORK_SLICE', default)).resolve()
    binary = framework / 'llama.framework/Versions/A/llama'
    if not binary.is_file() or hashlib.sha256(binary.read_bytes()).hexdigest() != pin['macBinarySHA256']:
        fail('Pinned Mac llama.framework missing or checksum mismatch. Run ./prepare-runtime.sh (framework only, no GGUF), or set LLAMA_FRAMEWORK_SLICE to its verified macOS slice.')
    manifest['runtimeBinarySHA256'] = pin['macBinarySHA256']
    manifest['framework'] = str(framework)
    flags = ['-D', 'LLM_LAB_NATIVE', '-F', str(framework), '-framework', 'llama', '-Xlinker', '-rpath', '-Xlinker', str(framework)]
fingerprint = hashlib.sha256(json.dumps({k:v for k,v in manifest.items() if k not in ('sourceCommit','sourceDirty')}, sort_keys=True).encode()).hexdigest()
marker = build / 'fingerprint'
executable = build / 'LLMLab'
if not executable.exists() or not marker.exists() or marker.read_text() != fingerprint:
    # No algorithm is copied/reimplemented. Core source paths above go directly to swiftc.
    # CLT-only Macs lack Observation macro plugins; exclude the app's observable UI owner.
    diagnostics = (repo / 'Nudge/LLMDiagnostics.swift').read_text()
    boundary = '@MainActor @Observable\nfinal class LLMDiagnostics'
    if diagnostics.count(boundary) != 1:
        fail('LLMDiagnostics platform boundary changed; audit the lab adapter before compiling.')
    (build / 'DiagnosticsPlatform.swift').write_text(diagnostics.split(boundary)[0].replace('import Observation\n', ''))
    # Keep the actual sound default enum, excluding only ActivityKit-specific properties.
    sound = (repo / 'Nudge/AlarmSound.swift').read_text()
    if sound.count('    var alertSound:') != 1:
        fail('AlarmSound platform boundary changed; audit adapter.')
    (build / 'SoundPlatform.swift').write_text(sound.split('    var alertSound:')[0].replace('import ActivityKit\n', '') + '}\n')
    # TaskDateRules needs only this error tag, never the SwiftData Reminder model.
    (build / 'PersistencePlatform.swift').write_text('enum Reminder { enum ValidationError: Error { case pastDate } }\n')
    sources = core + [build / name for name in ['DiagnosticsPlatform.swift', 'SoundPlatform.swift', 'PersistencePlatform.swift']]
    if native:
        runtime = (repo / 'Nudge/LlamaRuntime.swift').read_text()
        needle = '#if targetEnvironment(simulator)\n            parameters.n_gpu_layers = 0'
        if runtime.count(needle) != 1:
            fail('Runtime offload boundary changed; audit Mac CPU adapter.')
        runtime = mac_runtime(runtime)
        (build / 'MacCPURuntime.swift').write_text(runtime)
        sources.append(build / 'MacCPURuntime.swift')
    sources += contracts + sorted((lab / 'Sources/LLMLab').glob('*.swift')) + sorted((lab / 'Tests').glob('*.swift'))
    command = ['swiftc', '-target', platform.machine() + '-apple-macosx15.0', '-swift-version', '6', '-strict-concurrency=complete', '-parse-as-library']
    print('Building LLM Lab (' + mode + ') with production sources...', file=sys.stderr, flush=True)
    compiled = subprocess.run(command + flags + [str(p) for p in sources] + ['-o', str(executable)])
    if compiled.returncode:
        fail('Swift build failed; see compiler diagnostics above.')
    marker.write_text(fingerprint)
(build / 'build-info.json').write_text(json.dumps(manifest, ensure_ascii=False, indent=2))
env = dict(os.environ, LLM_LAB_ROOT=str(lab), LLM_LAB_BUILD_MANIFEST=str(build / 'build-info.json'))
os.execve(str(executable), [str(executable)] + sys.argv[1:], env)
