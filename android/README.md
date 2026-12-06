# NetScope for Android

Package `com.jo0sef.netscope2`, version 1.8.21 (code 26). Rebuilt from the published 1.8.9 APK (apktool project in `app/`) because the original source and signing key were lost.

- `app/`: apktool project (manifest, res, assets, smali). Smali class names keep the old package `com.jo0sef.netscope`; only the manifest package and the file provider authority changed to `com.jo0sef.netscope2`, so it installs next to the old app.
- `java/com/jo0sef/netscope/OldNotice.java`: one-time dialog (English or Arabic, follows the app language) asking the user to uninstall the old `com.jo0sef.netscope`. Called at the end of `MainActivity.onCreate`.
- `build.sh`: build and sign. `KEYSTORE=... KS_PASS=... ./build.sh` (alias `netscopekey`). Output `build/NetScope-android-<version>.apk`.
- Change the version in `app/apktool.yml`.

## Signing key
Every release must use the same key. It is NOT in this repo. Vault entries: "NetScope Android signing keystore" (base64 of the .jks) and "NetScope Android signing password". Alias `netscopekey`, CN=NetScope.

## Updater
The app asks GitHub `Jo0sef/NetScope/releases` for the newest tag with an `.apk` asset and prompts if it is higher than its own versionName. Tag `vX.Y.Z`, asset named like `NetScope-android-X.Y.Z.apk`.
