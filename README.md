# Rates Manara — Android App

A native Android app that wraps **https://rates.manaralights.com** (hosted on
Bluehost, backed by a PHP/MySQL app via phpMyAdmin). The website remains the
single source of truth for data and logic — this app is a native shell around
it, so any change you make on the website shows up in the app automatically,
with no app update required.

## What it does

- Loads `rates.manaralights.com` in a full-screen WebView.
- Keeps navigation inside the app for links on `manaralights.com`; opens
  other links (and `tel:` / `mailto:` / `sms:` links) in the phone's browser
  or matching app.
- Pull-to-refresh, native back-button navigation, and a loading progress bar.
- Friendly "no internet" / "failed to load" screens with a Retry button.
- Supports file uploads (`<input type="file">`, including camera capture)
  and file downloads (e.g. exported reports/PDFs) via the system Download
  Manager.
- Keeps you logged in between app launches (cookies/session persisted).
- HTTPS-only by network security policy — the app will refuse to load the
  site over plain HTTP.
- Light/dark theme support.

## Project structure

Standard Android Studio / Gradle project:

```
app/src/main/java/com/manaralights/rates/
  RatesManaraApp.kt      Application class
  MainActivity.kt         WebView shell: navigation, uploads, downloads, errors
app/src/main/res/         Layouts, strings, colors, themes, launcher icon
app/src/main/AndroidManifest.xml
```

Key config values (all in `app/src/main/res/values/strings.xml`):

- `site_url` — the URL loaded on launch (`https://rates.manaralights.com`)
- `site_host` — the domain kept inside the app (`manaralights.com`, includes
  subdomains)

## Building the app

You'll need **Android Studio** (Ladybug or newer) — this sandbox doesn't have
network access to Google's Maven repo, so the project couldn't be fully
compiled here. It was scaffolded with correct, standard Gradle/AGP/Kotlin
versions and the Gradle wrapper is included and verified to fetch Gradle
itself, but do a normal build once you open it locally to confirm.

1. Open the project root folder in Android Studio ("Open" → select this
   folder).
2. Let Gradle sync (Android Studio will download the Android SDK platform
   34 and build tools if you don't already have them).
3. Click **Run** to install on a device/emulator, or
   **Build → Generate Signed App Bundle / APK** to produce a release build
   for the Play Store.

Or from the command line, once Android Studio/SDK is set up and
`ANDROID_HOME` is configured:

```bash
./gradlew assembleDebug     # debug APK -> app/build/outputs/apk/debug/
./gradlew bundleRelease     # release AAB for Play Store (needs a signing config)
```

## Before publishing

- **App icon**: a simple placeholder icon (navy background, gold trend line)
  is included at `app/src/main/res/drawable/ic_launcher_*.xml`. Swap in your
  real logo before release — replace those two vector files (or generate
  a full icon set via Android Studio's Image Asset tool, right-click
  `res` → New → Image Asset).
- **App name**: currently "Rates Manara" — change `app_name` in
  `app/src/main/res/values/strings.xml` if you'd like something else.
- **Package name**: `com.manaralights.rates` — this becomes your permanent
  Play Store identifier, so confirm it before your first release
  (`applicationId` in `app/build.gradle.kts` and the folder structure under
  `app/src/main/java/`).
- **Signing**: you'll need a release keystore to publish to the Play Store.
  Android Studio can generate one for you (Build → Generate Signed App
  Bundle).
- **Play Store requirements**: a privacy policy URL, screenshots, and a
  short/full description are required for the Play Console listing. Since
  the app just displays your website, your existing website privacy policy
  usually covers this — link to it in the Play Console.

## Notes on the Bluehost / phpMyAdmin backend

This app doesn't talk to phpMyAdmin or your database directly — phpMyAdmin
is just how you manage the MySQL database behind your PHP website, and it
should stay locked down to your admin login only (not something the app
needs access to). The app only ever talks to the public
`rates.manaralights.com` pages over HTTPS, exactly like a mobile browser
would. If you later want the app to fetch structured data (e.g. exchange
rates as JSON) instead of rendering full pages, that would mean adding a
small PHP API endpoint on the Bluehost server — a bigger change than this
WebView shell, and a good next step if you want a more "native" feeling app.
