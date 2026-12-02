# Extended Ages (OpenEE64 mod)

A Lua mod for [OpenEE64](https://github.com/Empire-Unearthed/OpenEE64) that reshapes the chain of ages:

| Before | After |
|---|---|
| Prehistoric Age | Paleolithic Age |
| Stone Age | Mesolithic Age |
| (new, a copy of Stone) | Neolithic Age |
| Copper Age, Bronze Age | unchanged |
| Dark Age | Iron Age |
| Middle Ages … Industrial Age | unchanged |
| Atomic Age - WW1 | Machine Age |
| Atomic Age - WW2 | Atomic Age |
| Atomic Age - Modern | Information Age |
| Digital, Nano (and Art of Conquest's Space) | unchanged |

The Neolithic Age starts empty. It copies the Stone Age's cost, music and research buildings, and the computer
players treat it as the Stone Age. To give it content, set a unit's or tech's epoch in `main.lua`:

```lua
unit "Some Unit" { epoch = ee.epochs.neolithic }
technology "Some Tech" { epoch = ee.epochs.neolithic }
```

The game's other strings that name a renamed age (the epoch techs, "Tower - Prehistoric", "House - Prehistoric", "House - Stone", the
lobby's epoch ranges) are renamed with `ee.text`.

## Install

Copy the `Extended Ages` folder into OpenEE64's `Mods` folder. It is a `simulation` mod, on by default, so every
player in a game needs it. `Mods\mods.log` lists the chain of ages it ends with.
