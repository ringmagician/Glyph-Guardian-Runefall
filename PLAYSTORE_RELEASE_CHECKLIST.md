# Play Store Release Checklist

App name: Glyph Guardian: Runefall
Package name: com.orbitforge.glyphguardian
Current release engine: Godot 3.6.2

## Current Status

- The game is testable as a sideloaded Android APK.
- A signed Play-style Android App Bundle has been built with target SDK 35.
- The project has a new package ID and visible title.
- Obvious incentivized rating/sharing rewards have been removed.
- A first original mechanic has been added: Rune Streak damage bonuses for 5+ letter attacks.
- Placeholder original title/logo art replaces the upstream title images.

## Current Play Store Status

Google Play currently requires new apps and updates to target Android 15, API level 35 or higher.

The local release path now uses Godot 3.6.2 with Android Platform 35 and Build Tools 35.0.1. The current signed bundle is:

- `builds/glyph-guardian-play-release.aab`

Upload-key material is local only and ignored by git:

- `builds/keystore/glyph-guardian-upload-key.jks`
- `builds/keystore/upload-key-credentials.txt`

## Before Production Upload

- Replace placeholder logo/title art with production art.
- Replace or heavily redesign the player and enemy art.
- Replace music and high-impact sound effects, or verify asset rights individually.
- Add an in-game credits/licenses screen.
- Add a privacy policy URL.
- Enroll in Play App Signing and keep the upload key backed up privately.
- Upload the signed Android App Bundle from `builds/glyph-guardian-play-release.aab`.
- Test on at least three phone sizes and Android versions.
- Complete Play Console Data safety, Ads declaration, Content rating, and Target audience forms.

## Monetization Setup

Use optional monetization only:

- Rewarded ads for double coins, hints, and revive.
- Coin packs through Play Billing.
- Optional no-ads purchase after ads are integrated.

Avoid:

- Rewarding ratings.
- Rewarding reviews.
- Forced interstitials in the middle of battle.
- Ads that look like gameplay buttons.

## Store Listing Draft

Short description:
Forge words, trigger rune streaks, and defend a living archive from the Inkbound.

Full description:
Glyph Guardian: Runefall is a word-battle adventure where every word becomes an attack. Build longer words from the letter grid, unlock rune tiles, upgrade your guardian, and push deeper into the living archive.

Features:

- Word battles with tactical letter-grid combat.
- Rune Streak bonuses for strong 5+ letter plays.
- 50 story stages with escalating enemy encounters.
- Endless mode for high-score runs.
- Optional rewarded ads for extra boosts.
- Upgradeable guardian stats, potions, and rune tiles.

## Release Artifact Naming

- Debug testing: `builds/glyph-guardian-debug-signed.apk`
- Play release AAB: `builds/glyph-guardian-play-release.aab`
