# Why Android SDK tools need version care

English | [日本語](android-sdk.ja.md)

`Install-WUAndroidSdk` installs the Android SDK with the new Android CLI, but it also keeps the older tools available. This page explains why, and which versions need care.

## Android CLI and the established tools

`Install-WUAndroidSdk` installs the official Android CLI through WinGet, then uses `android sdk` to install the SDK packages required by the module. It also installs the Android SDK Command-Line Tools package at `cmdline-tools/latest` and adds `cmdline-tools\latest\bin` to both user and process `PATH` values. This keeps `sdkmanager`, `avdmanager`, `lint`, and the other established tools available alongside `android.exe`.

## Package names differ between the two tools

Android CLI package names use slash-separated paths. To inspect or install the command-line tools directly, use:

```powershell
android sdk list 'cmdline-tools/*' --all
android sdk install 'cmdline-tools/latest'
```

The older `sdkmanager` command uses semicolon-separated package names, for example `cmdline-tools;latest`. Keep that syntax when invoking `sdkmanager.bat` directly.

## Why the module does not use `android emulator`

Android CLI also documents an `android emulator` command, but its Windows implementation is currently disabled. `Install-WUAndroidSdk` therefore installs the `emulator` SDK package and leaves the module's existing PowerShell emulator functions in place; it does not depend on an Android CLI emulator subcommand.

## Flutter needs 3.47.3 or later with Command-Line Tools 23.0

Flutter 3.47.2 and earlier do not recognize Command-Line Tools 23.0 and later, so `flutter doctor --android-licenses` cannot detect the license status. Flutter 3.47.3 includes the fix. Update Flutter first:

```powershell
flutter upgrade
```

If a project must stay on an older Flutter release, use Command-Line Tools 22.0 instead. The legacy tool can install that version with:

```powershell
sdkmanager.bat --uninstall 'cmdline-tools;*'
sdkmanager.bat --install 'cmdline-tools;22.0'
```

The legacy command installs versioned files under `cmdline-tools\22.0`. If a consumer requires the conventional `cmdline-tools\latest\bin` location, move or copy that versioned directory to `latest` after installation. Android CLI continues to manage the other SDK packages; the version pin is only for license detection in older Flutter releases.

## References

| Reference | Summary |
| --- | --- |
| [Android CLI](https://developer.android.com/tools/agents/android-cli) | Describes Android CLI and its `android sdk` commands. |
| [sdkmanager](https://developer.android.com/tools/sdkmanager) | Describes the Android SDK Command-Line Tools and their package names. |
| [flutter/flutter#191487](https://github.com/flutter/flutter/issues/191487) | Reports that `flutter doctor` cannot detect the license status with Command-Line Tools 23.0. |
| [flutter/flutter#192133](https://github.com/flutter/flutter/pull/192133) | Brings the fix to the Flutter stable channel. The fix is included from tag 3.47.3. |
