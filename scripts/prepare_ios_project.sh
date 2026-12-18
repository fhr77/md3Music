#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "iOS project generation requires macOS and Xcode." >&2
  exit 2
fi
if [[ ! -d "$ROOT/ios/Runner.xcodeproj" ]]; then
  (cd "$ROOT" && flutter create --platforms=ios --org com.md3music --project-name md3music --no-pub .)
fi
bash "$ROOT/scripts/build_ios_rust.sh" aarch64-apple-ios
python3 "$ROOT/scripts/prepare_ios_project.py"
