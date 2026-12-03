#!/usr/bin/env bash
set -euo pipefail

# b12894: official released binary omits the simulator slice, so build both iOS slices.
readonly commit=ba16f3f8c9ba560657c211d507039c3856d38d05
readonly archive_sha256=8df3a9f657b8bbc7f3e90b27f60ebb553e7b398ecdec435a9153ef01caf2d5df
readonly cmake_version=4.1.3
readonly cmake_sha256=c49928ef376f563214902d0a9b5de619febc7d3cef9a42b8ce8e208911d3e50b
project_root="$(cd "$(dirname "$0")/.." && pwd)"
output="$project_root/build/llama"
fingerprint="$commit cmake-$cmake_version-$cmake_sha256 $(xcodebuild -version | tr '\n' ' ') $(xcrun --sdk iphoneos --show-sdk-version)"
if [[ -f "$output/build-version.txt" && -d "$output/llama.xcframework" ]] &&
   [[ "$(cat "$output/build-version.txt")" == "$fingerprint" ]]; then
    echo "Using cached llama.cpp b12894 device/simulator framework."
    exit 0
fi

# Metal is an optional Xcode component on fresh CI images.
if ! xcrun --sdk iphoneos metal --version >/dev/null 2>&1; then
    xcodebuild -downloadComponent metalToolchain
fi
mkdir -p "$output"
temporary="$(mktemp -d "$output/source.XXXXXX")"
trap 'rm -rf "$temporary"' EXIT
cmake_name="cmake-$cmake_version-macos-universal"
cmake_directory="$project_root/build/tools/$cmake_name"
if [[ ! -x "$cmake_directory/CMake.app/Contents/bin/cmake" ]]; then
    curl --fail --location --retry 3 \
        "https://github.com/Kitware/CMake/releases/download/v$cmake_version/$cmake_name.tar.gz" \
        --output "$temporary/cmake.tar.gz"
    echo "$cmake_sha256  $temporary/cmake.tar.gz" | shasum -a 256 --check
    tar -xzf "$temporary/cmake.tar.gz" -C "$temporary"
    mkdir -p "$project_root/build/tools"
    rm -rf "$cmake_directory"
    mv "$temporary/$cmake_name" "$cmake_directory"
fi
export PATH="$cmake_directory/CMake.app/Contents/bin:$PATH"
cmake --version
curl --fail --location --retry 3 \
    "https://codeload.github.com/ggml-org/llama.cpp/tar.gz/$commit" \
    --output "$temporary/source.tar.gz"
echo "$archive_sha256  $temporary/source.tar.gz" | shasum -a 256 --check
tar -xzf "$temporary/source.tar.gz" -C "$temporary"
(
    cd "$temporary/llama.cpp-$commit"
    # Upstream defaults: Metal ON, embedded Metal library ON, no server/examples/tests.
    bash build-xcframework.sh ios-device ios-sim
)
rm -rf "$output/llama.xcframework"
mv "$temporary/llama.cpp-$commit/build-apple/llama.xcframework" "$output/llama.xcframework"
printf '%s\n' "$fingerprint" > "$output/build-version.txt"
