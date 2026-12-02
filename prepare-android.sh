#!/usr/bin/env bash
# Adds the android project, icons, and the microphone permission. Safe to re-run.
set -e
[ -d android ] || npx cap add android
npx capacitor-assets generate --android --assetPath assets || echo "icon generation skipped"
M=android/app/src/main/AndroidManifest.xml
if ! grep -q "RECORD_AUDIO" "$M"; then
  sed -i 's#</manifest>#    <uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <queries><intent><action android:name="android.speech.RecognitionService" /></intent></queries>\n</manifest>#' "$M"
fi
npx cap sync android
