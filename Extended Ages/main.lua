-- Extended Ages
--   Prehistoric Age      -> Paleolithic Age
--   (new)                   Mesolithic Age, after Paleolithic
--   Stone Age            -> Neolithic Age
--   (new)                   Iron Age, after Bronze
--   Atomic Age - WW1     -> Machine Age
--   Atomic Age - WW2     -> Atomic Age
--   Atomic Age - Modern  -> Information Age
-- The new ages start empty: each copies the cost, music and research buildings of the age before it, and unlocks
-- nothing of its own until units or techs are given it (unit "X" { epoch = ee.epochs.iron }).

local E = ee.epochs

-- the names shown on screen
E.paleo         { title = "Paleolithic Age" }
E.stone         { title = "Neolithic Age" }
E.atomic_ww1    { title = "Machine Age" }
E.atomic_ww2    { title = "Atomic Age" }
E.atomic_modern { title = "Information Age" }

-- the new ages
local mesolithic = ee.epochs.add("mesolithic", "Mesolithic Age", { after = E.paleo })
local iron       = ee.epochs.add("iron",       "Iron Age",       { after = E.bronze })
mesolithic { name_id = "tech_epoch_mesolithic" }
iron       { name_id = "tech_epoch_iron" }

-- the game's other strings that name a renamed age
ee.text("tech_epoch_prehistoric",   "Epoch Paleolithic")
ee.text("tech_epoch_stone",         "Epoch Neolithic")
ee.text("tech_epoch_atomic_ww1",    "Epoch Machine")
ee.text("tech_epoch_atomic_ww2",    "Epoch Atomic")
ee.text("tech_epoch_atomic_modern", "Epoch Information")
ee.text("unit_tower_prehistoric",   "Tower - Paleolithic")
ee.text("unit_house_prehistoric",   "House - Paleolithic")
ee.text("prehistoric_to_dark_ages", "Paleolithic to Dark Ages")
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
