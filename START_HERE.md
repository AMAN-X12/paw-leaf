# PawLeaf: complete steps (Windows, Android phone, Firebase, tests, release)

Do the parts in order. Every command is for **PowerShell** in your project folder (the folder with `pubspec.yaml`).
If a step prints a red error, copy the FIRST red lines and send them to me.

---------------------------------------------------------------------
## PART 1: Put the new code in your project (5 min)

1. Make a backup: copy your project folder to `pawleaf_backup`.
2. Delete your old `lib` folder (this removes the old `lib\data\care_items_provider.dart`). Unzip `pawleaf_final.zip` into the project folder, so you now have:
   `lib/`, `test/`, `tool/`, `.github/`, `firestore.rules`, `README.md`, `START_HERE.md`, `DEMO_NOTES.md`.
3. Install ALL packages (your pubspec only has go_router and riverpod, so this is required):

```powershell
flutter pub add drift drift_flutter firebase_core firebase_auth cloud_firestore http image_picker local_auth get_it freezed_annotation json_annotation
flutter pub add --dev drift_dev build_runner freezed json_serializable mocktail
```

**If this prints "version solving failed" (drift_dev and freezed clash):** run these two and send me the output:
```powershell
flutter pub add drift drift_flutter firebase_core firebase_auth cloud_firestore http image_picker local_auth get_it
flutter pub add --dev drift_dev build_runner mocktail
flutter pub add freezed_annotation json_annotation
flutter pub add --dev freezed:^3.0.0 json_serializable
```
(The Week 12 sheet warns about this clash; the fix is one slightly older version of one package.)

4. Generate the code (Drift, Freezed, JSON). Run it again any time you change a table or the Breed model:
```powershell
dart run build_runner build --delete-conflicting-outputs
```
5. Check: `flutter analyze` (warnings are OK, red errors are not; `firebase_options.dart not found` is fixed in Part 3).

---------------------------------------------------------------------
## PART 2: Firebase account and project (15 min, free Spark plan, no credit card)

1. Open https://console.firebase.google.com and sign in with a Google account (the same Gmail you use for the course).
2. **Create a project** -> name it `pawleaf` -> Continue -> turn Google Analytics OFF -> Create project -> wait -> Continue.
3. Left menu **Build > Authentication > Get started > Sign-in method > Email/Password > Enable > Save**.
4. Left menu **Build > Firestore Database > Create database**:
   - Edition: Standard. Location: choose `asia-south1 (Mumbai)` (closest to Pakistan) or any. You cannot change it later.
   - Start in **production mode** > Create.
5. In Firestore open the **Rules** tab, delete everything, paste the content of `firestore.rules` from this project, click **Publish**.
6. Remember your **Project ID** (Project settings (gear) > General, e.g. `pawleaf-1a2b3`).

---------------------------------------------------------------------
## PART 3: Connect Firebase to the app (10 min)

1. Install **Node.js LTS** from https://nodejs.org (click Next until done). Close and reopen PowerShell. Check: `node -v`
2. Install the Firebase tools and log in (a browser opens, use the same Google account):
```powershell
npm install -g firebase-tools
firebase login
```
3. Install FlutterFire and make sure Windows can find it:
```powershell
dart pub global activate flutterfire_cli
$env:Path += ";$env:LOCALAPPDATA\Pub\Cache\bin"
```
   (To make this permanent: Windows search > "Edit environment variables" > Path > New > `%LOCALAPPDATA%\Pub\Cache\bin`.)
4. **Before** configuring, set a real app id: open `android/app/build.gradle.kts`, find
   `applicationId = "com.example.pawleaf"` and change it to something unique, e.g. `applicationId = "com.yourname.pawleaf"`.
   Do NOT change `namespace`.
5. Configure (replace the project id with yours from Part 2):
```powershell
flutterfire configure --project=pawleaf-1a2b3 --platforms=android,web
```
   Choose "Yes" if it asks to overwrite. It creates `lib/firebase_options.dart` and `android/app/google-services.json`.
6. Open `android/settings.gradle.kts` and `android/app/build.gradle.kts` and check the line
   `com.google.gms.google-services` exists in both `plugins { }` blocks. If it is missing, add:
   - in `android/settings.gradle.kts` plugins block: `id("com.google.gms.google-services") version "4.4.2" apply false`
   - in `android/app/build.gradle.kts` plugins block: `id("com.google.gms.google-services")`
7. In `android/app/build.gradle.kts` change `minSdk = flutter.minSdkVersion` to `minSdk = 24` (fingerprint package needs Android 7+).

---------------------------------------------------------------------
## PART 4: Android files for camera and fingerprint (3 min)

1. `android/app/src/main/AndroidManifest.xml`: inside `<manifest>`, above `<application>`, add:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
```
2. `android/app/src/main/kotlin/.../MainActivity.kt` must be exactly (keep your own `package` line at the top):
```kotlin
import io.flutter.embedding.android.FlutterFragmentActivity

class MainActivity : FlutterFragmentActivity()
```
3. Fingerprint dialog needs a screen lock on the phone (Settings > Security > Screen lock + enrol a fingerprint).

---------------------------------------------------------------------
## PART 5: Run on your Android phone (10 min first time)

1. Phone: Settings > About phone > tap **Build number** 7 times. Settings > Developer options > **USB debugging ON**.
   Samsung: if it is greyed out, turn OFF Settings > Security and privacy > Auto Blocker.
2. Plug in a DATA cable, choose "File transfer", tap **Allow** on the phone.
3. Run:
```powershell
flutter doctor
flutter devices
flutter run -d <your device id>
```
   The first build takes 5-10 minutes (normal). Press `r` for hot reload, `R` restart, `q` quit.
   After editing Manifest/Kotlin/Gradle files: stop (`q`) and run again.
4. Try: Sign up with a real-looking email and a 6+ character password -> you land on My Care.
   In Firebase console > Authentication > Users your account appears.
5. Test each feature once: add pet (Drift), add reminder (Reminders tab, kill the app, reopen: still there),
   Care log > Water (console > Firestore > users > your uid > careLog shows it), Photos > camera button (kill the app: photo still there),
   Discover > Dogs (breeds load; airplane mode on + reopen: saved list + offline banner), Settings > fingerprint.

---------------------------------------------------------------------
## PART 6: Tests and coverage (Week 15)

```powershell
flutter test
flutter test --coverage
dart run tool/coverage_summary.dart
```
- If an old `test\widget_test.dart` exists, delete it (it tests the old counter app).
- The tests need no phone, no internet and no sqlite: every data source is faked.
- Live demo like the lecture: change an expected text in `test\entities_test.dart` -> red, read Expected / Actual, change it back -> green.
- Paste the coverage table into README and name one red line. If the total is under 60%, send me the table.

---------------------------------------------------------------------
## PART 7: Accessibility issue (you must show ONE, with a screenshot)

What I already fixed (this is your story for the presentation):
1. The Log in / Sign up switch was a plain `GestureDetector`: a screen reader did not say it was a button. It now has `Semantics(button: true, selected: ...)`.
2. Icon-only buttons (back arrows, favourite heart, camera, add) had no label. They now have `tooltip:` which TalkBack reads.
3. Photos have `semanticLabel`.

To get your own screenshot (pick one):
- **Easiest, on the phone:** install **Accessibility Scanner** (Google, Play Store) > turn it on in Settings > Accessibility > open PawLeaf Login screen > tap its blue button. Screenshot the result.
- **In the app:** temporarily add `showSemanticsDebugger: true,` inside `MaterialApp.router(...)` in `lib/main.dart`, run, screenshot the Login screen, remove the line.
- To show a BEFORE: take the Accessibility Scanner or semantics screenshot of the Login switch first, then the same after the fix.

---------------------------------------------------------------------
## PART 8: Signed release build (APK + app bundle)

1. Make the keystore (ONE time; keep the file and passwords safe, NEVER commit them). Use the keytool that comes with Android Studio:
```powershell
& "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" -genkey -v -keystore $env:USERPROFILE\upload-keystore.jks -storetype JKS -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```
   (If that path does not exist, run `flutter doctor -v` and look for the "Java binary at:" folder; use `keytool.exe` from the same `bin`.)
   Answer the questions; remember the password.
2. Create `android/key.properties` (use forward slashes in the path):
```
storePassword=YOUR_PASSWORD
keyPassword=YOUR_PASSWORD
keyAlias=upload
storeFile=C:/Users/YOURNAME/upload-keystore.jks
```
3. Edit `android/app/build.gradle.kts`:
   - at the very TOP of the file (line 1) add:
```kotlin
import java.util.Properties
import java.io.FileInputStream
```
   - just above the `android {` line add:
```kotlin
val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}
```
   - inside `android { }` add `signingConfigs`, and in the existing `buildTypes { release { ... } }` set the signing config:
```kotlin
    signingConfigs {
        create("release") {
            keyAlias = keystoreProperties["keyAlias"] as String?
            keyPassword = keystoreProperties["keyPassword"] as String?
            storeFile = (keystoreProperties["storeFile"] as String?)?.let { file(it) }
            storePassword = keystoreProperties["storePassword"] as String?
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
```
   (Replace the old `signingConfig = signingConfigs.getByName("debug")` line.)
4. Make sure `.gitignore` contains (add if not):
```
android/key.properties
*.jks
*.keystore
android/app/google-services.json
```
5. Set the app name: in `AndroidManifest.xml` `android:label="PawLeaf"`.
6. Build:
```powershell
flutter clean
flutter pub get
flutter build apk --release
flutter build appbundle --release
```
   Outputs: `build\app\outputs\flutter-apk\app-release.apk` (install on a phone) and
   `build\app\outputs\bundle\release\app-release.aab` (this is the "signed release bundle" for the Play Store).
7. Install the release APK on your phone and test it once:
```powershell
adb install -r build\app\outputs\flutter-apk\app-release.apk
```
   (`adb` is in `C:\Users\YOURNAME\AppData\Local\Android\Sdk\platform-tools`.)
8. Show in the presentation: the `.aab` file (name + size) and that `key.properties` / `.jks` are NOT in GitHub (`git status`).
   You do not need to pay: the instructor publishes the best apps. Prepare 2-3 phone screenshots, a short description and an icon for the "release pack".

---------------------------------------------------------------------
## PART 9: GitHub, CI and tags

1. Create a repo on github.com (public or as your instructor says). In the project folder:
```powershell
git init
git add .
git status
```
   Check the list: NO `.jks`, NO `key.properties`. `lib/firebase_options.dart` SHOULD be there (not a secret; CI needs it to analyze).
```powershell
git commit -m "final project"
git branch -M main
git remote add origin https://github.com/YOURUSER/YOURREPO.git
git push -u origin main
git tag milestone-3
git tag milestone-4
git push origin --tags
```
2. GitHub > Actions tab: the "Flutter CI" run should turn green (it runs build_runner, analyze, tests, coverage).
3. In `README.md` replace `USER/REPO` in the badge, paste coverage table, add screenshots and a demo GIF.

---------------------------------------------------------------------
## Troubleshooting
| You see | Fix |
|---|---|
| `firebase_options.dart` not found | Part 3 step 5 |
| `app_database.g.dart` / `breed.freezed.dart` not found | `dart run build_runner build --delete-conflicting-outputs` |
| `no such table` after update | uninstall the app from the phone once, run again |
| `[core/no-app]` | `firebase_options.dart` missing or `Firebase.initializeApp` not reached |
| Login says "Wrong email or password" for a new user | use **Sign up** first |
| `permission-denied` in Care log | rules not published (Part 2 step 5) or you are logged out |
| Fingerprint "uiUnavailable" | Part 4 step 2, then stop and run again |
| Phone not listed | other cable, USB debugging, tap Allow |
| Gradle "Timeout waiting to lock" | `cd android; .\gradlew --stop` and run again |
| Build very slow first time | normal, wait |
