#!/usr/bin/env python3
"""Typecheck exact portable sources for iOS without adding them to shipping targets."""
from pathlib import Path
import subprocess
root=Path(__file__).resolve().parents[2]
# Generate the same audited platform-only adapters used by the macOS harness.
subprocess.run([str(root/'experiments/llm-lab/lab'),'self-test'],check=True)
sdk=subprocess.check_output(['xcrun','--sdk','iphoneos','--show-sdk-path'],text=True).strip()
sources=[root/'Nudge'/name for name in ['LLMReminderIntent.swift','ReminderInterpreter.swift','RecurrenceRule.swift','TaskDateRules.swift']]
sources += [root/'build/llm-lab/fixture'/name for name in ['DiagnosticsPlatform.swift','SoundPlatform.swift','PersistencePlatform.swift']]
sources += sorted((root/'experiments/llm-lab/Sources/Contracts').glob('*.swift'))
# No Lab runner, fixture type or macOS inference adapter is compiled here.
subprocess.run(['xcrun','swiftc','-sdk',sdk,'-target','arm64-apple-ios26.0','-swift-version','6','-strict-concurrency=complete','-parse-as-library','-typecheck']+[str(s) for s in sources],check=True)
print('PASS: exact contract and production domain sources typechecked for arm64 iOS 26')
