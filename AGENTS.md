# RPGBossBar development

Use the installed client's local Blizzard code and art exports for WoW API
and UI references. If the export is missing, stale, or its build is unknown,
ask for a refreshed export before drawing build-dependent conclusions.

Use Lua 5.1, four spaces, and a blank line between multiline functions.
Use StyLua 2.5.2 (`stylua --verify .`, `stylua --check .`) and Selene 0.31.0
(`selene .`). Check each maintained submodule from its own directory as well.
Leave vendored LibStub and LibSharedMedia unchanged.

Run the libraries' test suites. Validate the addon with Lua syntax checks,
TOC/XML file resolution, and manual in-game checks. Do not add addon tests.
