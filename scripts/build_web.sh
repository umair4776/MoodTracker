#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter pub get
flutter test
flutter build web --release
echo "Web build ready in build/web"
