# Mirai-Q (Flutter)

Offline-first AI learning app for secondary school students.
This drop contains **screen 1: Onboarding & Setup** (route `/onboarding`)
and a placeholder `/dashboard` that proves the saved data.

## Run it

You need a current stable Flutter (the `android/` folder follows Flutter's
latest template: Gradle 9.5.0, Android Gradle Plugin 9.3.1, Kotlin 2.4.20,
JDK 17 or newer). Run `flutter upgrade` first if your Flutter is older.

```bash
cd mirai_q
flutter pub get
flutter run
flutter test
```

Android is included: package `com.netxihub.miraiq`, launcher icon made from
the logo, and a launch screen in the app background colour instead of white.
Flutter creates `local.properties` and the Gradle wrapper files on the first
run.

iOS is included too (`ios/`): bundle id `com.netxihub.miraiq`, display name
Mirai-Q, minimum iOS 13.0, app icon made from the logo and a launch screen in
the app background colour. `Generated.xcconfig`, `Pods/` and
`GeneratedPluginRegistrant` are created by Flutter on the first
`flutter pub get` / build, so they are not in the folder.

To change the package name, edit `namespace` and `applicationId` in
`android/app/build.gradle.kts` and move `MainActivity.kt` to match.

## What is in screen 1

| Step | What it does |
|---|---|
| Welcome | Logo, promise, three plain facts. "Explore as a guest" skips the profile. |
| 1 Profile | Name, level, class, language, subjects, optional goals. Continue stays disabled until name, level, class and one subject are set. |
| 2 Device check | Reads platform, system and cores. Loading skeleton while it runs. Reports only what it can detect. |
| 3 AI availability | Explains Full local AI, Offline learning and Connected AI, and marks the current mode. |
| 4 Model choice | Planned model, size, Wi-Fi-only switch (on by default), Download now, Download later or Skip. |
| Finish | Summary, then the profile is written to the phone and the dashboard opens. |

Rules from the product docs that are already enforced:

- The profile is saved on the device before anything else, and there is no network call anywhere in this flow.
- The "onboarding complete" flag is written last, so a failed save never counts as finished.
- A failed or skipped model download never blocks lessons. Offline learning is a full mode, not an error.
- The app never claims AI support. `kNativeRuntimeIntegrated` in `lib/core/config/model_offer.dart` stays `false` until a real AI engine is wired in and a model has loaded on a device.

## Design

- Palette from the logo: signal blue `#2F95DA`, deep blue `#1B5F94`, ink `#150F1B`, on a cool grey background `#ECEFF2` (never pure white).
- One typeface, Schibsted Grotesk, bundled in `assets/fonts` (SIL Open Font License, see `OFL.txt`). Nothing is fetched at runtime, so it works offline.
- 4dp corners, hairline borders, no shadows, no glass, no gradients, no emoji, no hover effects.
- Text is never below 13sp and every tap target is at least 48dp.
- Skeleton loader on the device check. It holds still when the phone asks for reduced motion.

## Structure

```
lib/
  main.dart
  app/            app.dart, router.dart, theme/ (tokens, theme)
  core/           config, device probe, local store
  domain/         learner profile, device capabilities, subjects
  features/
    onboarding/   controller + one file per step
    dashboard/    placeholder
  shared/widgets/ button, tiles, chips, field, step bar, skeleton
```

## Decisions to revisit

- Local storage uses `shared_preferences` for this first screen. The docs call for Drift or Isar for the full data layer, which arrives with My Learning and Practice.
- State uses a plain `ChangeNotifier`. Riverpod can replace it when more screens share state.
- Free storage is not measured yet. It needs a platform plugin and is shown honestly as "Checked before any model download".
- The model name, quantisation and size are the planned values from the docs and are labelled "not final".
