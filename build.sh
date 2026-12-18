#!/usr/bin/env bash
# Rebuilds PhoneRemote.apk from the decoded sources and signs it.
# The signing key is not in the repo: point KEYSTORE at it (default ./phone-remote.keystore)
# and set KEYSTORE_PASS. Builds signed with a different key cannot update an installed copy.
set -euo pipefail
cd "$(dirname "$0")"

SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
BT="$SDK/build-tools/35.0.0"
KEYSTORE="${KEYSTORE:-phone-remote.keystore}"
: "${KEYSTORE_PASS:?Set KEYSTORE_PASS to the keystore password}"

apktool b decoded -o build-unsigned.apk
"$BT/zipalign" -f -p 4 build-unsigned.apk build-aligned.apk
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass "pass:$KEYSTORE_PASS" --key-pass "pass:$KEYSTORE_PASS" \
    --out PhoneRemote.apk build-aligned.apk
rm -f build-unsigned.apk build-aligned.apk

echo "Built $(pwd)/PhoneRemote.apk"
