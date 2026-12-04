# Changelog

## [Unreleased]

### Added
- Add support for Retail 12.1.7
- Choose **Encounter Boss Types** per profile in Edit Mode or addon settings. Elite, World Boss, Rare Elite, and Rare are selected by default. In either menu, hover over an enemy type to see what it includes or over **Track Target** to see how single-target tracking differs.
- Standard mode now shows nearby bosses, rare elites, and rares when WoW has not assigned encounter boss frames. A matching direct target is shown even outside nameplate range. Ordinary elites are opt-in under **Nearby Enemy Types**. Turn off **Show Nearby Enemies** for encounter-only tracking.

### Changed
- Resetting an individual setting now removes its saved override, so it follows future changes to the default. Existing profiles do not need conversion.
- Boss, target, and nearby bars now update only the row whose name, health, or power changed. Hidden candidates no longer listen for power updates.

### Fixed
- Refresh boss names when a boss slot changes occupants or the name arrives late, and recheck boss slots when their classification or targetability changes.
- Only offer health bar and spark atlases available on the current client. Profiles using unavailable art now get a fallback without losing their saved choices.
- Use the correct Edit Mode layout name when switching between Gamepad and custom layouts or renaming the active layout
- Keep the default accent artwork visible when only its color, size, or offset is customized.

## [12.1.5-15] - 2026-11-05

### Added
- Add support for World of Warcraft: Forever 1.60.1

## [12.1.5-14] - 2026-10-06

- Updated for WoW 12.1.5.
