# Commercialization Audit

Working title: Glyph Guardian: Runefall

Source base: Word Charmer: Spell The Magic
Repository: https://github.com/vipulbehl/Word-Charmer-Spell-The-Magic
Repo license: Apache-2.0
Release engine target: Godot 3.6.2

## Current Strengths

- Complete word-combat loop: selected letters validate against a dictionary and trigger attacks.
- Existing mobile game structure: splash, home, level select, shop, upgrades, daily rewards, pause, game over, and level-complete flows.
- Monetization hooks already exist: rewarded ads and Google Play Billing integration points.
- Retention hooks already exist: daily coins, unlock chests, staged level progression, endless mode, achievements, and leaderboards.
- Asset-rich project: hundreds of PNGs, Spriter animation files, UI sprites, sound effects, and background music.

## Immediate Risks

- The bundled art, audio, title image, wizard identity, enemy identity, store text, share/rate links, and save-game names still strongly identify the original game.
- Google Play can reject or suspend derivative apps that provide the same experience without original value.
- No separate asset attribution/credits file was found. Keep Apache-2.0 notices, but plan to replace most visual/audio assets before publishing.
- Android export settings are local and ignored by git. Package name and signing are configured locally, but AdMob app IDs, billing products, and Play Games IDs still need to be replaced before monetization.
- Local export verification currently uses Godot 3.6.2 and Android API 35 tooling.

## First Build Tasks

1. Install Godot 3.6.2 and open `project.godot`.
2. Enable `NativeLib` and `import_scml` from Project > Project Settings > Plugins.
3. Configure Android custom build and current Android SDK/JDK paths.
4. Recreate or import the Android export preset with package name `com.orbitforge.glyphguardian`.
5. Replace all Google Play IDs, billing SKUs, AdMob IDs, share links, rate links, and save-game names.
6. Run the game on desktop first, then export a debug APK and signed release AAB.

## Originality Tasks Before Play Store

1. Replace the title/logo and all "Word Charmer" references.
2. Replace the wizard with a new mascot and rename gameplay text around the new identity.
3. Replace or heavily redesign the enemy roster.
4. Replace the main menu/loading/background art and store art.
5. Add at least one new core mechanic beyond the original word attack loop.
6. Add new progression, missions, item names, and level pacing.
7. Create an in-game licenses/credits screen for Apache-2.0, Godot, plugins, and third-party assets.

## Suggested Product Direction

Turn the base into a faster mobile word-battle roguelite:

- New theme: animated glyph creatures defending a floating library.
- New mascot: a small rune-forging apprentice instead of a wizard.
- New enemies: ink spirits, paper golems, cursed quills, mimic books.
- New mechanic: elemental word bonuses based on first/last letter, word length streaks, and board hazards.
- New retention: daily word quest, weekly endless tower, unlockable mascots, cosmetic spell trails.
- New monetization: rewarded ads for optional boosts, coin packs, no-ads IAP, and cosmetic bundles.
