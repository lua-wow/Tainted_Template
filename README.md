# Tainted_Template

A sample World of Warcraft addon that customizes [Tainted](https://github.com/lua-wow/Tainted) by code.
Fork it, rename it and change it to build your own customization.

## What it does

The example in [`modules/actionbars/`](modules/actionbars/) remodels Tainted's action bars. Like Tainted,
[`core.lua`](modules/actionbars/core.lua) is the entry point (`PostInit`) and calls one method per bar,
each in its own file (`bar1.lua`, `bar2.lua`, `bar3.lua`):

- Bars 1, 2 and 3 are stacked at the bottom of the screen: bar 1 on top, then bar 2, then bar 3.
- Bar 2 is one row of 12 buttons instead of two halves beside bar 1.
- Bar 3 is always shown instead of fading out in combat.
- The extra and zone ability buttons sit above bar 1.

## Install

1. Install [Tainted](https://github.com/lua-wow/Tainted).
2. Download the latest release zip of this addon and extract it into `Interface/AddOns/`.

## Make your own

1. Fork or clone this repository, or download the release zip.
2. Rename `Tainted_Template` to your addon name: the folder, `Tainted_Template.toc`,
   `Tainted_Template.lua` and the TOC comment in `.github/workflows/interface.yml`.
3. Update the TOC metadata (`Title`, `Notes`, `Author`, `X-Website`). Keep `## Dependencies: Tainted`
   and keep `## Interface:` in sync with Tainted's TOC.
4. Add your customizations under `modules/<module>/`, mirroring Tainted's layout, and list each Lua file
   in the TOC.

Tainted's engine is `ns.E` (set in [`Tainted_Template.lua`](Tainted_Template.lua)) and its modules are
reached with `ns.E:GetModule(name)`. Define a module's `PostInit` to change what it built; Tainted calls
it right after the module's `Init` succeeds:

```lua
local _, ns = ...
local ActionBars = ns.E:GetModule("ActionBars")

function ActionBars:PostInit()
    -- self.ActionBar1, self.ActionBar2, ... exist here (nil if action bars are disabled)
end
```

Like Tainted, there is no configuration: decisions are made in code.

Problems found in Tainted while customizing are listed in [`docs/issues.md`](docs/issues.md).

## Development

```bash
make help       # list commands
make luacheck   # run static analysis
```

Pushing a `v*` tag publishes a GitHub release with the zipped addon, built by [lua-wow/packager](https://github.com/lua-wow/packager) (`exclude.lst` lists what stays out).

## License

Please, read file [LICENSE](LICENSE)
