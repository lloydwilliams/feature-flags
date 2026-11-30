#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

# Runs hello-app on the Android emulator, booting it first if needed. Extra
# arguments pass through to `flutter run`, e.g. `./run-hello-app.sh --release`.

# Homebrew's android-commandlinetools cask installs the SDK here. Respect an
# existing ANDROID_HOME (Android Studio puts it under ~/Library/Android/sdk).
export ANDROID_HOME="${ANDROID_HOME:-/opt/homebrew/share/android-commandlinetools}"
export PATH="$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools:$PATH"

# Shared with flutter-app/run-sample-flutter.sh, which creates it if missing.
AVD_NAME="${AVD_NAME:-sample_flutter}"

# Boot the emulator if no Android device is attached yet.
if ! adb devices | grep -q -E 'device$'; then
  if ! emulator -list-avds | grep -qx "$AVD_NAME"; then
    echo "No emulator named $AVD_NAME. Create it with ../flutter-app/run-sample-flutter.sh," >&2
    echo "or set AVD_NAME to one listed by: emulator -list-avds" >&2
    exit 1
  fi
  echo "Starting emulator $AVD_NAME …"
  emulator -avd "$AVD_NAME" -no-snapshot-save >/dev/null 2>&1 &
  adb wait-for-device
  until [ "$(adb shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = "1" ]; do
    sleep 2
  done
fi

flutter pub get
flutter run "$@"
