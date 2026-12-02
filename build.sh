#!/usr/bin/env bash
# Local build (needs Node 20+, JDK 21, Android SDK). Output: maliyar.apk
set -e
npm install
./prepare-android.sh
(cd android && ./gradlew assembleDebug)
cp android/app/build/outputs/apk/debug/app-debug.apk maliyar.apk
echo "Done: maliyar.apk"
