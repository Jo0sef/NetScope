#!/usr/bin/env bash
# Builds NetScope Android from this project. Needs: JDK 11+, curl, unzip, zip, python3.
# Usage: KEYSTORE=/path/netscope.jks KS_PASS=... [KS_ALIAS=netscopekey] ./build.sh
# Output: build/NetScope-android-<versionName>.apk
set -euo pipefail
cd "$(dirname "$0")"
ROOT=$PWD; T=$ROOT/.tools; B=$ROOT/build
: "${KEYSTORE:?set KEYSTORE to the signing keystore path}"; : "${KS_PASS:?set KS_PASS}"; KS_ALIAS=${KS_ALIAS:-netscopekey}
mkdir -p "$T" "$B"
get() { [ -e "$T/$2" ] || { echo "download $2"; curl -fsSL -o "$T/$2" "$1"; }; }
get https://github.com/iBotPeaches/Apktool/releases/download/v2.10.0/apktool_2.10.0.jar apktool.jar
get https://repo1.maven.org/maven2/org/eclipse/jdt/ecj/3.33.0/ecj-3.33.0.jar ecj.jar
get https://dl.google.com/android/repository/build-tools_r34-linux.zip bt.zip
get https://dl.google.com/android/repository/platform-33_r02.zip p33.zip
get https://github.com/pxb1988/dex2jar/releases/download/v2.4/dex-tools-v2.4.zip d2j.zip
[ -d "$T/android-14" ] || unzip -q "$T/bt.zip" -d "$T"
[ -d "$T/android-13" ] || unzip -q "$T/p33.zip" -d "$T"
[ -d "$T/dex-tools-v2.4" ] || unzip -q "$T/d2j.zip" -d "$T"
BT=$T/android-14; AJ=$T/android-13/android.jar
chmod +x "$T"/dex-tools-v2.4/*.sh "$BT"/* 2>/dev/null || true

# 1. Build the resource/smali base (the app without the replaced player classes).
rm -rf "$B/work" && mkdir -p "$B/work" && cp -r app "$B/work/app"
java -jar "$T/apktool.jar" b "$B/work/app" -o "$B/base.apk"

# 2. Jar of the base app classes, used only as compile classpath for the Java patches.
sh "$T/dex-tools-v2.4/d2j-dex2jar.sh" -f -o "$B/base.jar" "$B/base.apk" >/dev/null

# 3. Compile the Java sources in java/ (UTF-8 is required: Arabic strings) and dex them.
rm -rf "$B/classes" "$B/dex" && mkdir -p "$B/classes" "$B/dex"
java -jar "$T/ecj.jar" -encoding UTF-8 -1.8 -nowarn -cp "$B/base.jar:$AJ" -d "$B/classes" java
"$BT/d8" --min-api 24 --lib "$AJ" --classpath "$B/base.jar" --output "$B/dex" $(find "$B/classes" -name '*.class')

# 4. Add as classes2.dex. resources.arsc must stay uncompressed.
rm -rf "$B/z" && mkdir "$B/z" && (cd "$B/z" && unzip -q "$B/base.apk" && cp "$B/dex/classes.dex" classes2.dex \
  && rm -f ../unaligned.apk && zip -q -X -r ../unaligned.apk . -x resources.arsc && zip -q -X -0 ../unaligned.apk resources.arsc)

# 5. Align and sign.
VN=$(sed -n 's/^  versionName: //p' app/apktool.yml)
OUT=$B/NetScope-android-$VN.apk; rm -f "$OUT"
"$BT/zipalign" -f -p 4 "$B/unaligned.apk" "$B/aligned.apk"
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass env:KS_PASS --ks-key-alias "$KS_ALIAS" --out "$OUT" "$B/aligned.apk"
"$BT/apksigner" verify "$OUT" && echo "signature ok"
"$BT/aapt2" dump badging "$OUT" > "$B/badging.txt"; head -1 "$B/badging.txt"
echo "built $OUT"
