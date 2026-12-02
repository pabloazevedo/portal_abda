#!/usr/bin/env bash
# Gera AAB Release no Ubuntu para faixa Internal testing da Play Console.
# Assinatura: PORTAL_UPLOAD_STORE_* ou keystore debug (smoke).
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
export JAVA_HOME="${JAVA_HOME:-/usr/lib/jvm/java-21-openjdk-amd64}"
export PATH="$ANDROID_HOME/cmdline-tools/latest/bin:$ANDROID_HOME/platform-tools:$PATH"

cd "$ROOT/mobile/android"
printf 'sdk.dir=%s\n' "$ANDROID_HOME" > local.properties

FLAVOR="${FLAVOR:-prod}"
case "$FLAVOR" in
  prod) TASK=bundleProdRelease; OUT_DIR=prodRelease; AAB=app-prod-release.aab ;;
  staging) TASK=bundleStagingRelease; OUT_DIR=stagingRelease; AAB=app-staging-release.aab ;;
  dev) TASK=bundleDevRelease; OUT_DIR=devRelease; AAB=app-dev-release.aab ;;
  *) echo "FLAVOR inválido: $FLAVOR (prod|staging|dev)" >&2; exit 2 ;;
esac

echo "==> ./gradlew :app:$TASK"
./gradlew --parallel ":app:$TASK"

OUT="app/build/outputs/bundle/${OUT_DIR}/${AAB}"
ls -lh "$OUT"
echo "AAB: $ROOT/mobile/android/$OUT"
echo "Upload: Play Console → Testing → Internal testing → Create release"
echo "Data safety: ver mobile/android/PLAY_DATA_SAFETY.md"
