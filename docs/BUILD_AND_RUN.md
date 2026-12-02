# Build and run Smart Athan

This guide is for Windows 10/11 and the owner's Redmi Note 8 Pro (Android 11, MIUI). It also works on macOS and Linux with the obvious path changes.

> Status after T1: the app opens, shows the four screens, switches between English and Arabic (RTL), and the Settings screen proves that Flutter and the Kotlin engine talk to each other. **No Athan is scheduled or played yet**; that arrives with T2–T5.

## 1. Install the tools (once)

1. **Git for Windows**: <https://git-scm.com/download/win>.
2. **Android Studio** (latest stable): <https://developer.android.com/studio>. During setup keep *Android SDK*, *Android SDK Platform-Tools* and *Android Virtual Device* ticked. Then open **More Actions → SDK Manager** and install:
   - *SDK Platforms*: **Android 16 (API 36)**.
   - *SDK Tools*: **Android SDK Build-Tools 36**, **Android SDK Command-line Tools (latest)**, **NDK (Side by side) 28.2.13676358**, **Android SDK Platform-Tools**.
   - In **Settings → Plugins** install the **Flutter** plugin (it also installs Dart).
3. **Flutter 3.50.1** (the project pins this exact version):
   - Download the 3.50.1 stable zip for Windows from <https://docs.flutter.dev/release/archive> and extract it to `C:\src\flutter` (not under `Program Files`).
   - Add `C:\src\flutter\bin` to your user `Path` (Start → "Edit environment variables for your account" → Path → New).
   - Open a **new** PowerShell window and run:
     ```powershell
     flutter --version          # must say 3.50.1
     flutter doctor --android-licenses   # answer y to each
     flutter doctor
     ```
     `flutter doctor` should show green ticks for Flutter, Android toolchain and Android Studio. Visual Studio / Chrome warnings can be ignored.
   - Optional: if you use [FVM](https://fvm.app), `fvm use` in the project folder picks 3.50.1 from `.fvmrc`.
4. Android Studio ships its own JDK, which Flutter uses automatically. If `flutter doctor` complains about Java, run `flutter config --jdk-dir "C:\Program Files\Android\Android Studio\jbr"`.

## 2. Get the code

```powershell
cd C:\src
git clone https://github.com/Omar-Nasri/Smart-Athan-Mobile-Application.git
cd Smart-Athan-Mobile-Application
git checkout main            # or the PR branch you are reviewing
flutter pub get
```

Generated code (database, Pigeon bridge, translations) is committed, so nothing else is needed to build. After changing `lib/core/database/tables.dart`, `pigeons/engine_api.dart` or an `.arb` file, regenerate:

```powershell
dart run build_runner build --delete-conflicting-outputs
dart run pigeon --input pigeons/engine_api.dart
flutter gen-l10n
```

## 3. Prepare the Redmi Note 8 Pro

1. **Developer options:** Settings → About phone → tap **MIUI version** 7 times.
2. Settings → Additional settings → **Developer options**:
   - **USB debugging**: on.
   - **Install via USB**: on (MIUI asks you to sign in to a Mi account for this; without it, installs from the PC are refused).
   - **USB debugging (Security settings)**: on (lets the app receive taps from tests; optional).
3. Connect the phone with a data cable, choose **File transfer** in the USB notification, and accept the **Allow USB debugging?** prompt (tick *Always allow*).
4. Windows normally installs the driver automatically. If `flutter devices` does not list the phone, install the *Google USB Driver* from Android Studio's SDK Manager (SDK Tools tab) and reconnect.
5. Check:
   ```powershell
   flutter devices
   ```
   You should see something like `Redmi Note 8 Pro (mobile) • <id> • android-arm64 • Android 11 (API 30)`.

## 4. Run on the phone

```powershell
flutter run                 # debug build, hot reload with "r", quit with "q"
```

The first build downloads Gradle and Android libraries and can take 5–10 minutes. The app installs as **"Smart Athan (debug)"** with package id `com.smartathan.debug`.

Install without a PC session:

```powershell
flutter build apk --debug
flutter install             # or: adb install -r build\app\outputs\flutter-apk\app-debug.apk
```

Every CI run on GitHub also attaches the debug APK: open the PR → **Checks** → **CI** → *Artifacts* → `smart-athan-debug-apk`, download it to the phone and open it (allow "Install unknown apps" for your file manager when MIUI asks).

## 5. What to check after T1

1. The app opens on **Home** with the green header and four tabs (Home, Athan, Alerts, Settings).
2. **Settings → Language → العربية**: all text turns Arabic and the layout mirrors (Home tab moves to the right). Close the app from recents and reopen it: Arabic is kept.
3. **Settings → Theme → Dark/Light** works and is kept after restart.
4. **Settings → Native engine** shows **Connected**, *Contract version 1*, your phone (`Xiaomi Redmi Note 8 Pro, Android API 30`) and *Kotlin replied in N ms*. This is the real Flutter ↔ Kotlin bridge on your phone. Tap **Test again** to repeat it.
5. *Scheduling engine: Not built yet (T4).* This is expected.

Please report what you see; nothing on the device has been verified by the developers.

## 6. Tests

```powershell
flutter analyze
flutter test --exclude-tags screenshots     # Dart unit + widget tests
cd android; .\gradlew.bat :app:testDebugUnitTest; cd ..   # Kotlin unit tests (after one flutter build)
flutter test integration_test -d <device-id>              # bridge tests on the phone or an emulator
```

`flutter test integration_test` installs a test build on the phone and runs the Pigeon bridge tests against the real Kotlin code. Screenshot files in `docs/screenshots/` are regenerated with `flutter test --tags screenshots --update-goldens`.

## 7. Release build (later, PM-05)

Release signing reads `android/key.properties`, which is git-ignored and must never be committed:

```properties
storeFile=C:\\keys\\smart-athan-upload.jks
storePassword=...
keyAlias=upload
keyPassword=...
```

Without that file, `flutter build apk --release` still works but is signed with the debug key (not uploadable to Google Play).

## 8. Troubleshooting

| Problem | Fix |
|---|---|
| `INSTALL_FAILED_USER_RESTRICTED` on the Redmi | Turn on **Install via USB** in Developer options and accept the on-phone prompt during install. |
| Phone not listed by `flutter devices` | Re-plug the cable, choose File transfer, accept the debugging prompt; install the Google USB Driver. |
| `Unsupported class file major version` / Java errors | Use Android Studio's JDK: `flutter config --jdk-dir "C:\Program Files\Android\Android Studio\jbr"`. |
| Build complains about the NDK | Install NDK **28.2.13676358** in SDK Manager → SDK Tools (tick "Show Package Details"). |
| Very long path errors on Windows | Keep the project at a short path like `C:\src\...` and run `git config --system core.longpaths true` as administrator. |
