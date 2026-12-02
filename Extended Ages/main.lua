-- Extended Ages
--   Prehistoric Age      -> Paleolithic Age
--   Stone Age            -> Mesolithic Age
--   (new)                   Neolithic Age, a copy of Stone, right after it
--   Dark Age             -> Iron Age
--   Atomic Age - WW1     -> Machine Age
--   Atomic Age - WW2     -> Atomic Age
--   Atomic Age - Modern  -> Information Age
-- The Neolithic Age starts empty: it copies the Stone Age's cost, music and research buildings, and unlocks nothing
-- of its own until units or techs are given it (unit "X" { epoch = ee.epochs.neolithic }).

local E = ee.epochs

-- the names shown on screen
E.paleo         { title = "Paleolithic Age" }
E.stone         { title = "Mesolithic Age" }
E.dark          { title = "Iron Age" }
E.atomic_ww1    { title = "Machine Age" }
E.atomic_ww2    { title = "Atomic Age" }
E.atomic_modern { title = "Information Age" }

-- the new age
local neolithic = ee.epochs.add("neolithic", "Neolithic Age", { after = E.stone })
neolithic { name_id = "tech_epoch_neolithic" }

-- the game's other strings that name a renamed age
ee.text("tech_epoch_prehistoric",   "Epoch Paleolithic")
ee.text("tech_epoch_stone",         "Epoch Mesolithic")
ee.text("tech_epoch_dark",          "Epoch Iron")
ee.text("tech_epoch_atomic_ww1",    "Epoch Machine")
ee.text("tech_epoch_atomic_ww2",    "Epoch Atomic")
ee.text("tech_epoch_atomic_modern", "Epoch Information")
ee.text("unit_tower_prehistoric",   "Tower - Paleolithic")
ee.text("unit_house_prehistoric",   "House - Paleolithic")
ee.text("unit_house_stone",         "House - Mesolithic")
ee.text("prehistoric_to_dark_ages", "Paleolithic to Iron Age")
ee.text("atomic_age_to_nano_age",   "Machine Age to Nano Age")

local chain, e = {}, E.paleo
for _ = 1, 40 do
    if e == nil then break end
    chain[#chain + 1] = e.title
    local n = e.next
    if n == nil or n:name() == e:name() then break end
    e = n
end
ee.log("the ages: " .. table.concat(chain, ", "))
