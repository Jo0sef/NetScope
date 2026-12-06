#!/bin/bash
# Builds an UNSIGNED NetScope.ipa on Linux with clang+lld and the iOS SDK headers/stubs from theos/sdks.
# Needs: clang (>=15, with ObjC), lld, an iPhoneOS SDK dir. Set SDK=/path/to/iPhoneOS16.5.sdk (git clone --depth 1 --filter=blob:none --sparse https://github.com/theos/sdks).
# micromamba: micromamba create -p env -c conda-forge clang=17 lld llvmdev
set -e
SDK=${SDK:?set SDK}; CC=${CC:-clang}
$CC -target arm64-apple-ios14.0 -isysroot "$SDK" -Ivendor -fobjc-arc -O2 -Wno-deprecated-declarations -c main.m -o main.o
$CC -target arm64-apple-ios14.0 -isysroot "$SDK" -fuse-ld=lld -framework UIKit -framework Foundation -framework QuartzCore -framework CoreGraphics -framework SystemConfiguration -framework CoreLocation main.o -o NetScope
rm -rf Payload && mkdir -p Payload/NetScope.app && cp NetScope Info.plist Payload/NetScope.app/
[ -d assets ] && cp -r assets/* Payload/NetScope.app/
zip -qr NetScope-unsigned.ipa Payload && rm -rf Payload
echo "built NetScope-unsigned.ipa (unsigned)"
