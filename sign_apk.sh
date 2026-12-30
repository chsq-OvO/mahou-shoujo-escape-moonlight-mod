#!/bin/bash
# zipalign + sign + verify the 0.04 Moonlight-console Android APK.
# Produces the standard coexist APK (the separate pure edition was removed).
#
# Secrets are NOT stored in this repository. Supply your own keystore and
# password through environment variables:
#   MAHOU_KEYSTORE        path to your .jks / .keystore     (required)
#   MAHOU_KEYSTORE_PASS   keystore & key password           (required)
#   MAHOU_KEY_ALIAS       key alias                         (default: cosmetic)
#   APK_TOOLS_ROOT        directory holding tools/jdk, tools/bt (default: <repo>/../apk)
#   JAVA                  java executable                   (default: <tools>/jdk/jdk-17.0.21.1+2/bin/java.exe)
#   ANDROID_BT            directory holding lib/apksigner.jar & zipalign.exe
#                         (default: <tools>/bt/android-15)
set -euo pipefail
BASE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$BASE/.." && pwd)"
ROOT="${APK_TOOLS_ROOT:-$PROJECT_ROOT/apk}"
OUT="$BASE/apk_out"
BT="${ANDROID_BT:-$ROOT/tools/bt/android-15}"
JAVA="${JAVA:-$ROOT/tools/jdk/jdk-17.0.21.1+2/bin/java.exe}"
APKSIGNER="$BT/lib/apksigner.jar"
ZIPALIGN="$BT/zipalign.exe"
: "${MAHOU_KEYSTORE:?set MAHOU_KEYSTORE to the path of your keystore (.jks/.keystore)}"
: "${MAHOU_KEYSTORE_PASS:?set MAHOU_KEYSTORE_PASS to your keystore/key password}"
KS="$MAHOU_KEYSTORE"
PASS="$MAHOU_KEYSTORE_PASS"
ALIAS="${MAHOU_KEY_ALIAS:-cosmetic}"
cd "$OUT"

sign_variant() {
  local unsigned="$1" final="$2"
  local aligned="aligned-${unsigned}"
  echo "==== zipalign $unsigned ===="
  "$ZIPALIGN" -p -f 4 "$unsigned" "$aligned"
  "$ZIPALIGN" -c -p 4 "$aligned" | tail -1
  echo "==== apksigner sign $unsigned ===="
  "$JAVA" -jar "$APKSIGNER" sign \
    --ks "$KS" --ks-key-alias "$ALIAS" --ks-pass "pass:$PASS" --key-pass "pass:$PASS" \
    --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false \
    --out "$final" "$aligned"
  echo "==== apksigner verify $final ===="
  "$JAVA" -jar "$APKSIGNER" verify --verbose --print-certs --min-sdk-version 21 "$final" | grep -E 'Verifies|Verified using|Signer #1 certificate (DN|SHA-256)|Number of s'
  echo "==== sizes ===="
  ls -l "$unsigned" "$aligned" "$final" | awk '{print $5, $9}'
}

sign_variant unsigned-coexist.apk final-coexist.apk
