# CLAUDE.md

## Project

`Tainted_Template` is a sample World of Warcraft addon that customizes the
[`Tainted`](https://github.com/lua-wow/Tainted) UI by code. It is a separate addon that
depends on `Tainted`: players/developers install both, then fork or clone this repository,
rename it and change it to build their own customization.

This repository exists to show *how* to do that. Keep it minimal and readable: every file
is an example someone will copy.

## How it extends Tainted

- Declare the dependency in the TOC: `## Dependencies: Tainted`.
- Tainted's engine is reachable globally as `_G.Tainted` (`../Tainted/core/init.lua`);
  its modules via `E:GetModule(name)` (e.g. `"ActionBars"`). Tainted's `ns` (C, A, L, P)
  is private to Tainted — don't assume anything else is reachable; verify in Tainted's code
  and mark what you can't verify as "unverified".
- Customize from this addon only. Never copy Tainted code wholesale to override it.
- `../Tainted` is **read-only**: read it to learn its API, never edit it.
- If a customization can't be done cleanly from outside (missing hook, hardcoded anchor,
  behavior baked into a module, private state), don't hack around it silently: describe it
  in `docs/issues.md` (see below).

## Example: action bars

The shipped example remodels Tainted's action bars 1, 2 and 3:

- Bars 1, 2 and 3 are stacked: bar 1 on top, bar 2 below it, bar 3 below bar 2.
  Each is a single row of 12 buttons.
- Bar 2: Tainted splits it into left/right halves beside bar 1
  (`../Tainted/modules/actionbars/bar2.lua`). Show it as one row of 12 buttons, like bars 1 and 3.
- Bar 3: Tainted fades it out in combat (`../Tainted/modules/actionbars/bar3.lua`).
  Remove/disable that visibility behavior; bar 3 is always shown.
- Anything in Tainted anchored to bar 2 or bar 3 (e.g. to bar 2's halves) and affected by
  these changes must be repositioned/fixed from this addon too. Find every such anchor in
  Tainted's code; don't assume the list.

## Structure

- `Tainted_Template.toc`: metadata, dependency on Tainted, and the load order of every Lua
  file (listed directly in the TOC; no `init.xml`).
- `Tainted_Template.lua`: entry point.
- `modules/<module>/`: customizations, mirroring Tainted's layout
  (e.g. `modules/actionbars/` for the example above).
- `docs/issues.md`: Tainted issues found while customizing.
- `README.md`: how to install, fork/download, rename and customize. The code is the main
  explanation; the README complements it.
- `CHANGELOG.md`: kept. Released versions publish a zip that users can download and use as
  their own starting point.
- `Makefile`, `.luacheckrc`, `exclude.lst`, `.github/workflows/`: lint and release tooling.

Forks rename `Tainted_Template` to their own name (folder, TOC, entry file).

## Rules

Same rules as Tainted — read `../Tainted/CLAUDE.md` (Philosophy, Changing code,
Compatibility) and `../Tainted/docs/compatibility.md`. In short:

- No configuration: no options UI, slash-command settings or SavedVariables. Decisions are
  made in code.
- Minimalism and efficiency as in Tainted.
- Lua 5.1 / WoW runtime; `local addon, ns = ...`; no new globals.
- Support the same clients as Tainted; keep `## Interface:` in sync with Tainted's TOC.
  Never assume an API exists on every client; never invent an API.

## Tainted issues (`docs/issues.md`)

Record problems in Tainted that block or complicate a customization. One entry per issue:

- **Title**
- **Where**: Tainted file and line(s)
- **Problem**: what Tainted does
- **Impact**: why it blocks or complicates customization from this addon
- **Suggestion**: proposed change in Tainted (unverified if not tested)
- **Clients**: affected game clients

Never create issues on GitHub. I review `docs/issues.md` and open approved issues on the
Tainted repository myself.

## Git & GitHub

- Read-only git operations are allowed (status, diff, log, show, blame).
- No git write operations: no commit, add, tag, push, or history changes.
- Don't create, edit or comment on GitHub issues/PRs (here or on Tainted).

## Verifying

- After Lua changes, run `make luacheck` and report the result.
