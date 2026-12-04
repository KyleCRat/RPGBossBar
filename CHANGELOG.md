# Changelog

## [12.1.7-16] - 2026-12-04

### Added
- Added support for Retail 12.1.7 while retaining Forever 1.60.1 support.
- When WoW provides no encounter boss frames, the bar now shows nearby bosses, rare elites, and rares by default. Selecting a matching enemy shows it even outside nameplate range. To include ordinary elites, select **Elite** under **Nearby Enemy Types**. Turn off **Show Nearby Enemies** for encounter-only tracking.
- Choose **Encounter Boss Types** separately in Edit Mode or addon settings. Elite, World Boss, Rare Elite, and Rare are selected by default for encounter frames. Hover over a type or **Track Target** to see what it tracks.

### Changed
- Existing profiles work with LibSimpleDB 2.0 without conversion. Resetting an individual setting now makes it follow future changes to the default.
- Name, health, and power changes update only the affected bar. Hidden enemies no longer trigger power updates.

### Fixed
- Boss names now refresh when a slot changes occupants or a name arrives late. The bar also rechecks bosses when their type changes or they become targetable or untargetable.
- Health bar and spark menus now offer only artwork available on the current client. Profiles with unavailable art use a fallback without losing their saved choices.
- Edit Mode now uses the correct layout name when switching between Gamepad and custom layouts or renaming the active layout.
- Default accent artwork stays visible when only its color, size, or offset is customized.

## [12.1.5-15] - 2026-11-05

### Added
- Add support for World of Warcraft: Forever 1.60.1
