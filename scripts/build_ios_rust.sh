#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DEVICE_TARGET="aarch64-apple-ios"
SIMULATOR_TARGET="aarch64-apple-ios-sim"
MANIFEST="$ROOT/kugou_api_server/rust/ios_ffi/Cargo.toml"
FRAMEWORKS="$ROOT/third_party/kugou_server_ios/ios/kugou_server_ios/Frameworks"
HEADERS="$ROOT/third_party/kugou_server_ios/ios/kugou_server_ios/FrameworkHeaders"
DEST="$FRAMEWORKS/kugou_server.xcframework"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "iOS Rust builds require macOS with Xcode command-line tools." >&2
  exit 2
fi
for tool in cargo rustup xcodebuild; do
  command -v "$tool" >/dev/null || { echo "$tool is required for the Apple build." >&2; exit 2; }
done

rustup target add "$DEVICE_TARGET" "$SIMULATOR_TARGET"
for target in "$DEVICE_TARGET" "$SIMULATOR_TARGET"; do
  cargo build --locked --release --target "$target" --manifest-path "$MANIFEST"
done

DEVICE_LIB="$ROOT/kugou_api_server/rust/target/$DEVICE_TARGET/release/libmd3music_ios_ffi.a"
SIMULATOR_LIB="$ROOT/kugou_api_server/rust/target/$SIMULATOR_TARGET/release/libmd3music_ios_ffi.a"
[[ -f "$DEVICE_LIB" ]] || { echo "Cargo did not produce $DEVICE_LIB" >&2; exit 1; }
[[ -f "$SIMULATOR_LIB" ]] || { echo "Cargo did not produce $SIMULATOR_LIB" >&2; exit 1; }

mkdir -p "$FRAMEWORKS"
TEMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TEMP_DIR"' EXIT
xcodebuild -create-xcframework \
  -library "$DEVICE_LIB" -headers "$HEADERS" \
  -library "$SIMULATOR_LIB" -headers "$HEADERS" \
  -output "$TEMP_DIR/kugou_server.xcframework"

EXPECTED_DEST="$ROOT/third_party/kugou_server_ios/ios/kugou_server_ios/Frameworks/kugou_server.xcframework"
[[ "$DEST" == "$EXPECTED_DEST" ]] || { echo "Unexpected XCFramework destination." >&2; exit 2; }
if [[ -e "$DEST" ]]; then rm -rf "$DEST"; fi
cp -R "$TEMP_DIR/kugou_server.xcframework" "$DEST"
echo "Prepared Rust iOS XCFramework: $DEST"
