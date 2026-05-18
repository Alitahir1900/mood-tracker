#!/usr/bin/env bash
set -euo pipefail

FLUTTER_DIR="${FLUTTER_DIR:-/tmp/flutter}"

rm -rf "$FLUTTER_DIR"
git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"

export PATH="$FLUTTER_DIR/bin:$PATH"

flutter config --enable-web
flutter pub get
flutter build web --release
