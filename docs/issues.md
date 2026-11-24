# Tainted issues

Problems in [Tainted](https://github.com/lua-wow/Tainted) that block or complicate a customization
from this addon. Paths are relative to Tainted's repository.

## Bar 2 layout is private and built around bar 1

- **Where**: `modules/actionbars/bar2.lua:15-20`, `:32-62`, `:70-87`
- **Problem**: `UpdateAnchor` centers the element on `MODULE.ActionBar1`. `CreateBackground` sizes it to
  two 6-button halves plus bar 1's width and anchors `Left`/`Right` to its edges. `UpdateButtonPosition`
  anchors button 1 to `Left` and button 7 to `Right`. All of it lives in `element_proto`, local to the file.
- **Impact**: a single row of 12 still needs four steps after the bar is built: resize the element,
  stretch `Left` over it, re-anchor button 7 to button 6 and hide `Right`. `SetBackgroundShown` (`:64-68`)
  still toggles the hidden `Right` backdrop.
- **Suggestion** (unverified): let a customization replace the layout before the bar is created, e.g.
  expose the proto (`MODULE.ActionBar2Proto`) or read the split from a proto field (`split = true`).
- **Clients**: all.

## Extra and zone ability holders use fixed screen offsets

- **Where**: `modules/actionbars/core.lua:327-344`
- **Problem**: `TaintedExtraAbilityHolder` and `TaintedZoneAbilityHolder` are anchored at
  `BOTTOM, UIParent, BOTTOM, 0, 80` and `0, 70`, not relative to bar 1. They are local to `Init` and only
  reachable through their global names.
- **Impact**: when bar 1 moves, they stay put and overlap the bars. A customization has to re-anchor them
  by global name after `Init`.
- **Suggestion** (unverified): anchor them to `self.ActionBar1`'s `TOP` (falling back to `UIParent` when
  bar 1 is missing) and store them on the module (e.g. `self.ExtraAbilityHolder`, `self.ZoneAbilityHolder`).
- **Clients**: all except Classic Era (they are not created when `E.isVanilla`).
