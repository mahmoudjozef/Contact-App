#!/usr/bin/env bash
set -euo pipefail
SDK_DIR="$(mktemp -d)/flutter"
git clone --depth 1 --branch 3.50.4 https://github.com/flutter/flutter.git "$SDK_DIR"
export PATH="$SDK_DIR/bin:$PATH"
export CI=true
flutter precache --web
flutter pub get
flutter build web --release
