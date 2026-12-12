#!/bin/bash
# Build LibRead v1.0 (final) from source/
# Requisitos: apktool, zipalign, apksigner, keytool (JDK)
# Variaveis de ambiente (com padroes):
#   SDK_DIR    diretorio do Android SDK build-tools (padrao /opt/asdk/bt36/android-16)
#   KEYSTORE   keystore de assinatura (padrao ./folha.keystore; se nao existir, gera um de debug)
set -e
cd "$(dirname "$0")"

SDK_DIR="${SDK_DIR:-/opt/asdk/bt36/android-16}"
KEYSTORE="${KEYSTORE:-./folha.keystore}"
APKSIGNER="$SDK_DIR/apksigner"

BUILD=build
rm -rf "$BUILD"
mkdir -p "$BUILD"

echo ">> Compilando smali + recursos com apktool"
apktool b source -o "$BUILD/app-unsigned.apk" --use-aapt2

echo ">> Alinhando e assinando"
zipalign -f 4 "$BUILD/app-unsigned.apk" "$BUILD/app-aligned.apk"
if [ ! -f "$KEYSTORE" ]; then
  echo ">> Gerando keystore de debug em $KEYSTORE"
  keytool -genkeypair -keystore "$KEYSTORE" -storepass folha123 -keypass folha123 \
    -alias folha -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=LibRead, O=LibRead, C=BR" >/dev/null 2>&1
fi
"$APKSIGNER" sign --ks "$KEYSTORE" --ks-key-alias folha \
  --ks-pass pass:folha123 --key-pass pass:folha123 --v2-signing-enabled true --v3-signing-enabled true \
  --out "$BUILD/LibRead-v1.0.apk" "$BUILD/app-aligned.apk"

echo ">> Pronto: $BUILD/LibRead-v1.0.apk"
