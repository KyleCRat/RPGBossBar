# RPG Boss Bar

RPG Boss Bar adds a large, RPG-inspired boss health display to the World of Warcraft interface. It presents active boss units in a single decorative bar designed to be readable without taking attention away from the encounter.

![RPG Boss Bar example](https://github.com/KyleCRat/RPGBossBar/blob/main/images/RPGBossBarExample.gif)

## Features

- Displays up to five active bosses in one segmented bar
- Can show nearby rare, elite, and boss enemies when the game has not assigned encounter boss units
- Can track a single enemy hard or soft target instead of boss units
- Shows each boss's name, current health, and health percentage
- Automatically appears when supported boss units are active and hides afterward
- Integrates with Blizzard Edit Mode for positioning and configuration
- Supports horizontal and vertical boss bar layouts
- Supports Blizzard atlas textures, LibSharedMedia fonts, status bars, and borders
- Includes configurable profile skins for Alliance, Horde, covenant, and Vigor-inspired themes
- Configurable dimensions, colors, fonts, font outlines, textures, sparks, accents, borders, power bars, and text offsets
- Includes a test mode for configuring the display outside an encounter
- Provides account-wide profiles with per-character profile selection
- Supports creating, copying, renaming, deleting, importing, and exporting profiles

## Compatibility

Release **12.1.5-15** supports World of Warcraft: Midnight (Retail 12.1.0 and 12.1.5) and World of Warcraft: Forever 1.60.1.

The development version targets Retail 12.1.7 and Forever 1.60.1. It recognizes the Gamepad Edit Mode layout on clients that provide it.

Release archives include all required libraries. For a Git checkout, run `git submodule update --init --recursive` from the RPGBossBar directory.

## Getting Started

Open Blizzard Edit Mode and select **RPG Boss Bar**. The addon automatically previews up to two boss bars while Edit Mode is active, subject to the active profile's Maximum Frames setting.

The Edit Mode panel provides controls for:

- Profile skin selection and skin application
- Target tracking, maximum frames, frame position, width, height, background color, border appearance, and vertical layout
- Boss name font, size, outline, color, and vertical offset
- Health font, size, outline, color, visibility, and vertical offset
- Health bar texture, color, and desaturation
- Percentage visibility and horizontal offset
- Spark texture, color, blend mode, width, and height
- Power bar texture, color, border, text, size, and visibility
- Decorative accent selection, color, offsets, custom atlas, scaling, rotation, and mirroring

**Track Target**, **Maximum Frames**, **Encounter Boss Types**, **Show Nearby Enemies**, and **Nearby Enemy Types** appear directly below **Test Frames**, above the collapsible sections. Hover over a type in either dropdown to see what it includes.

The same controls are available under **General** in **Settings > AddOns > RPG Boss Bar**, opened with `/rpgbb settings`. Changes stay synchronized with Edit Mode. Previews started here stop when you close the menu or leave the addon's category.

**Hide Default Boss Frames** is also available in General and defaults to off. It hides Blizzard's boss frames for the active profile without affecting RPG Boss Bar. Unchecking it restores Blizzard's normal boss-frame visibility. Changes made in combat apply after combat ends.

**Encounter Boss Types** defaults to **Elite**, **World Boss**, **Rare Elite**, and **Rare**. This filters only enemies in WoW's encounter boss frames, so selecting **Elite** here does not show ordinary dungeon enemies. An assigned boss slot takes priority even if its boss is dead or filtered out; nearby enemies never fill an encounter slot.

**Show Nearby Enemies** is on by default. When no encounter boss slots are assigned, it shows living, attackable NPCs from the nameplates WoW exposes, in or out of combat. Your directly selected target also appears if it matches **Nearby Enemy Types**, even outside nameplate range or with enemy nameplates turned off. A target already shown by its nameplate keeps its row; otherwise it takes a free slot or replaces the lowest-priority displayed enemy when the bar is full. Clearing the target leaves only eligible nameplates.

**Nearby Enemy Types** defaults to **Game-Identified Boss**, **World Boss**, **Rare Elite**, and **Rare**. **Game-Identified Boss** matches enemies WoW marks as bosses even when their listed type is **Elite** or **Normal**. **World Boss** matches the listed type instead. If a dungeon boss has no encounter frame and WoW identifies it only as **Elite**, enabling **Elite** here will show it, but will also include ordinary dungeon elites.

Nearby nameplates prioritize bosses, then rare elites, rares, and elites. Turn off **Show Nearby Enemies** to return to encounter-only tracking without changing your selections. Neither filter affects previews or Track Target.

**Maximum Frames** defaults to 5 and applies to both sources. For encounters, living bosses of the selected types fill the available positions in boss-unit order, skipping dead, missing, or filtered bosses. With a limit of 2, if `boss2` dies while `boss1` and `boss3` are still eligible, `boss3` takes the second position.

Enable **Track Target** to show one bar for your selected living, attackable enemy instead of tracking bosses. Your hard target takes priority; when no hard target is selected, the bar follows your soft enemy target. Dead hard and soft targets are hidden. Selecting a friendly, helpful, or dead hard target hides the bar, even if a living soft enemy target is available. Target changes update its name, health, and power immediately, and the bar remains visible outside combat while a living enemy is selected. Maximum Frames and Test Frames are disabled at 1 in this mode; turning it off restores your saved boss-frame limit.

In target mode, Edit Mode shows live enemy-target information. With neither a hard target nor a soft enemy target, it shows a single preview instead; selecting a helpful or dead hard target still hides the bar.

Outside Edit Mode or a boss encounter, use `/rpgbb test [1-5]` to request between one and five preview bars. Previews also respect Maximum Frames.

Vertical layout stacks boss bars instead of splitting the frame horizontally. Skins are designed primarily for horizontal layouts, so vertical mode may require manual adjustment. Center Accent settings control the accents used on secondary vertical bars.

The health bar and spark texture menus show the Blizzard atlases available on your current client. A missing health bar atlas falls back to the standard Blizzard bar texture. A missing spark falls back to Blizzard Spark, or is hidden if neither atlas exists. Your saved artwork choices are preserved.

## Profiles

Profiles are stored account-wide, while each character selects which profile to use. Frame position and appearance settings are stored in the active profile.

Open profile management with `/rpgbb settings` or the **Manage Profiles** button in Edit Mode. From there you can:

- Apply a bundled profile skin to the active profile
- Create a new profile from a bundled profile skin
- Create an empty profile
- Switch the current character to another profile
- Copy settings from another profile
- Rename or delete profiles
- Export the active profile as text
- Import settings into the active profile

Importing or copying a profile overwrites the active profile's current settings.

## Commands

| Command | Description |
| --- | --- |
| `/rpgbb` | Display command help |
| `/rpgbb test [1-5]` | Toggle test mode, optionally using the specified number of bars |
| `/rpgbb settings` | Open general settings and profile management |
| `/rpgbb debug` | Toggle diagnostic chat messages |
| `/rpgbb reset` | Clear stored settings from the active profile and use defaults |

Short aliases are available for `test` (`t`), `settings` (`s`), and `debug` (`d`).

## Author

Yvairel
