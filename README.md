# Glyph Guardian: Runefall

Glyph Guardian: Runefall is a mobile word-battle game built with Godot 3.6.2. The project began from the open-source Word Charmer: Spell The Magic codebase and is being turned into a distinct commercial-ready game with a new title, package name, story direction, safer monetization rules, and an Android Play Store release path.

Original upstream repository: https://github.com/vipulbehl/Word-Charmer-Spell-The-Magic

## Current Status

- Engine: Godot 3.6.2 stable
- Android package: `com.orbitforge.glyphguardian`
- App name: `Glyph Guardian: Runefall`
- Android target SDK: 35
- Android minimum SDK: 21
- Local debug APK path: `builds/glyph-guardian-godot36-debug.apk`
- Local Play release AAB path: `builds/glyph-guardian-play-release.aab`

The generated APK/AAB files and signing keys are intentionally ignored by git. Rebuild them locally when preparing a release.

## What Changed From The Upstream Game

- Rebranded visible title and package identity.
- Replaced upstream title/logo images with new placeholder Glyph Guardian branding.
- Rethemed story/tutorial/loading/end-game text around guardians, runes, and the Inkbound.
- Removed coin rewards for ratings and sharing.
- Updated save-game names and local encrypted save identifiers.
- Added a Rune Streak combat mechanic: 5+ letter attacks build a streak and gain bonus damage.
- Added Play Store readiness documentation and privacy/notice drafts.
- Set up a Godot 3.6.2 Android API 35 release build path.

This is still an originality pass, not a final art pass. Before a public production launch, replace or heavily redesign more character, enemy, background, music, and sound assets so the game has a clearly independent identity.

## Repository Layout

- `project.godot` - Godot project settings.
- `Scenes/` - Main gameplay, menu, level, store, and UI scenes.
- `Scripts/` - GDScript gameplay, integrations, save, UI, and combat logic.
- `Resources/` - Art, UI, sprites, sound, music, fonts, and animation resources.
- `Data/` - Dictionary and level/game data.
- `addons/` - Godot plugins used by the project.
- `COMMERCIALIZATION_AUDIT.md` - Current commercial risks and originality plan.
- `TODO_REBRAND.md` - Rebrand and productization checklist.
- `PLAYSTORE_RELEASE_CHECKLIST.md` - Play Store release checklist.
- `PRIVACY_POLICY_DRAFT.md` - Draft privacy policy text.
- `THIRD_PARTY_NOTICES.md` - Third-party/license notes.

Ignored local-only folders:

- `tools/` - Local Godot/JDK/SDK downloads.
- `builds/` - APK/AAB outputs and local upload keystore.
- `android/` - Generated Godot Android custom build template.
- `export_presets.cfg` - Local export presets with machine-specific paths.
- `.import/` and `*.import` - Godot import cache.

## Requirements

Install these before building:

- Godot `3.6.2.stable.official`
- Java JDK 17
- Android SDK Command Line Tools
- Android SDK Platform Tools 35 or newer
- Android SDK Platform 35
- Android Build Tools 35.x

Recommended Android SDK packages:

```powershell
sdkmanager "platform-tools" "platforms;android-35" "build-tools;35.0.1"
```

Godot Android export documentation:
https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_android.html

## First-Time Setup

1. Clone the repository.

```powershell
git clone https://github.com/ringmagician/Glyph-Guardian-Runefall.git
cd Glyph-Guardian-Runefall
```

2. Open the project in Godot 3.6.2.

Use Godot's Project Manager and import/select `project.godot`.

3. Enable required plugins.

In Godot, open `Project > Project Settings > Plugins` and enable:

- `NativeLib`
- `Import SCML`

4. Configure Android paths.

In Godot, open `Editor > Editor Settings > Export > Android` and set:

- Android SDK Path
- Java SDK Path
- Debug Keystore path, user, and password if exporting debug builds

5. Install Android build template if you need custom Android/AAB export.

In Godot, use:

```text
Project > Install Android Build Template
```

This creates the local `android/` folder. It is ignored by git because it is generated.

## Running The Game In Godot

1. Open `project.godot` in Godot 3.6.2.
2. Let Godot finish importing assets.
3. Enable the required plugins if they are disabled.
4. Press `F5` or click Play.

If Godot asks for a main scene, select the existing project main scene from the game scenes.

## Android Debug Build

Create an Android export preset in Godot:

- Platform: Android
- Export format: APK
- Package name: `com.orbitforge.glyphguardian`
- App name: `Glyph Guardian: Runefall`
- Architectures: `arm64-v8a` and `armeabi-v7a`
- Target SDK: 35

Then export a debug APK to:

```text
builds/glyph-guardian-debug.apk
```

Install on a connected Android device:

```powershell
adb install -r builds/glyph-guardian-debug.apk
```

## Play Store Release Build

Google Play requires modern Android target SDK support for new apps and updates. This project has been verified locally with target SDK 35 using Godot 3.6.2.

Recommended release flow:

1. Install Godot 3.6.2 and Android SDK Platform 35.
2. Install the Android build template from Godot.
3. Create a private upload keystore.
4. Create an Android export preset for an Android App Bundle.
5. Set package name to `com.orbitforge.glyphguardian`.
6. Export a signed `.aab`.
7. Upload the `.aab` to Play Console Internal Testing first.

Never commit upload keystores or keystore passwords. The local build output and keystore directory are ignored by `.gitignore`.

## Play Console Upload Checklist

Before production:

- Create a Google Play Console developer account.
- Create a new app named `Glyph Guardian: Runefall`.
- Enroll in Play App Signing.
- Upload the signed Android App Bundle.
- Complete the app content forms:
  - Data Safety
  - Ads declaration
  - Content rating
  - Target audience
  - Privacy policy URL
- Add store listing screenshots, feature graphic, icon, short description, and full description.
- Release to Internal Testing.
- Test on multiple real devices.
- Promote to Closed/Open Testing.
- Publish to Production only after QA.

## Monetization Guide

Use optional, player-friendly monetization:

- Rewarded ads for optional revives.
- Rewarded ads for double coins after a completed level.
- Rewarded ads for hints or extra boosts.
- Play Billing coin packs.
- Optional no-ads purchase.
- Cosmetic bundles after more original art is added.

Avoid:

- Rewarding ratings or reviews.
- Rewarding social sharing in a misleading way.
- Forced ads during active combat.
- Ads styled as gameplay buttons.
- Publishing with test ad unit IDs.

Before monetization release:

1. Create an AdMob app.
2. Add rewarded ad units.
3. Replace placeholder/test ad IDs in the project.
4. Create Play Billing products in Play Console.
5. Replace placeholder SKU/product IDs in the project.
6. Update the privacy policy and Data Safety form.

## Commercialization Notes

This repository includes an Apache-2.0 upstream codebase, but code license permission is not the same as complete product readiness. Art, audio, store presentation, and gameplay identity should be treated carefully.

Read these before publishing:

- `COMMERCIALIZATION_AUDIT.md`
- `TODO_REBRAND.md`
- `THIRD_PARTY_NOTICES.md`
- `PLAYSTORE_RELEASE_CHECKLIST.md`
- `PRIVACY_POLICY_DRAFT.md`

## Troubleshooting

If Android export fails because Java or Android SDK paths are missing:

- Reopen Godot Editor Settings.
- Confirm `export/android/java_sdk_path`.
- Confirm `export/android/android_sdk_path`.
- Restart Godot after changing paths.

If the AAB export fails from Godot but Gradle is generated:

```powershell
cd android/build
.\gradlew.bat bundleRelease --stacktrace
```

If Android resource merging complains about `.import` files inside `android/build/res`, remove generated `.import` files from the generated Android folder and make sure `android/**`, `.import/**`, and `*.import` are excluded from export resources.

If disk space is low:

- Delete local `tools/` downloads.
- Delete old `builds/` artifacts.
- Delete generated `android/build/build` output and rebuild.

## License

The original upstream project is licensed under Apache-2.0. Preserve upstream notices and add attribution for any new third-party assets or plugins used in this fork.

See `THIRD_PARTY_NOTICES.md` for current notes.
