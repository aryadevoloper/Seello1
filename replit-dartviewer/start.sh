#!/usr/bin/env bash
set -e
cd "$(dirname "$0")"
export FLUTTER_HOME="$PWD/.local/flutter"
export PATH="$FLUTTER_HOME/bin:$FLUTTER_HOME/bin/cache/dart-sdk/bin:$PATH"
if [ ! -x "$FLUTTER_HOME/bin/flutter" ]; then
  echo "[DartViewer] Mengunduh Flutter SDK stable (pertama kali bisa cukup lama)..."
  mkdir -p .local
  git clone https://github.com/flutter/flutter.git -b stable --depth 1 "$FLUTTER_HOME"
fi
export FLUTTER_BIN="$FLUTTER_HOME/bin/flutter"
echo "[DartViewer] Menyiapkan Flutter Web..."
flutter config --enable-web
flutter precache --web
flutter --version
npm install
npm start
