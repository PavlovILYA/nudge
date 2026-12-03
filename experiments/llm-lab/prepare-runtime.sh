#!/usr/bin/env bash
set -euo pipefail
lab_root="$(cd "$(dirname "$0")" && pwd)"
# Explicit setup command: downloads only the pinned ~75 MB framework; never the GGUF.
python3 - "$lab_root" "$@" <<'PY'
import hashlib, json, pathlib, shutil, stat, subprocess, sys, tempfile, zipfile
root = pathlib.Path(sys.argv[1]); pin = json.loads((root / 'runtime.lock.json').read_text())
output = root.parent.parent / 'build/llm-lab/vendor'
with tempfile.TemporaryDirectory() as work:
    if len(sys.argv) == 4 and sys.argv[2] == '--archive':
        archive = pathlib.Path(sys.argv[3]).resolve()
    elif len(sys.argv) == 2:
        archive = pathlib.Path(work) / 'llama.zip'
        subprocess.run(['curl', '--fail', '--location', '--retry', '3', pin['archiveURL'], '--output', str(archive)], check=True)
    else:
        sys.exit('Usage: ./prepare-runtime.sh [--archive /path/to/llama-b12894-xcframework.zip]')
    if hashlib.sha256(archive.read_bytes()).hexdigest() != pin['archiveSHA256']:
        sys.exit('Pinned runtime archive checksum mismatch')
    with zipfile.ZipFile(archive) as packed:
        destination = pathlib.Path(work) / 'verified'
        packed.extractall(destination)
        # zipfile writes symlink contents as regular files; restore framework Versions links.
        for entry in packed.infolist():
            if stat.S_ISLNK(entry.external_attr >> 16):
                link = destination / entry.filename
                link.unlink()
                link.symlink_to(packed.read(entry).decode())
    candidates = list(destination.rglob('llama.xcframework'))
    if len(candidates) != 1:
        sys.exit('Unexpected framework archive layout')
    target = output / 'build-apple/llama.xcframework'
    target.parent.mkdir(parents=True, exist_ok=True)
    if target.exists(): shutil.rmtree(target)
    shutil.copytree(candidates[0], target, symlinks=True)
    print('Verified runtime:', target / 'macos-arm64_x86_64')
PY
