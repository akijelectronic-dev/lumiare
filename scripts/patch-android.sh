#!/usr/bin/env bash
# Adds camera/mic/media permissions + portrait lock to the Capacitor Android manifest (safe to run many times)
set -e
M=android/app/src/main/AndroidManifest.xml
add() { grep -q "$1\"" "$M" || sed -i "/<application/i\    <uses-permission android:name=\"$1\" />" "$M"; }
for p in android.permission.CAMERA android.permission.RECORD_AUDIO android.permission.MODIFY_AUDIO_SETTINGS \
         android.permission.READ_MEDIA_IMAGES android.permission.READ_MEDIA_VIDEO; do add "$p"; done
grep -q WRITE_EXTERNAL_STORAGE "$M" || sed -i '/<application/i\    <uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" android:maxSdkVersion="32" />' "$M"
grep -q 'hardware.camera"' "$M" || sed -i '/<application/i\    <uses-feature android:name="android.hardware.camera" android:required="false" />' "$M"
grep -q screenOrientation "$M" || sed -i 's/<activity/<activity android:screenOrientation="portrait"/' "$M"
echo "Manifest patched:"; grep -E "uses-permission|screenOrientation" "$M"
