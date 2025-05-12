module Types.Item where

import Types.Color

data Item = Item {
    itemName :: String,
    itemDescription :: [String],
    isVisible :: Bool -- Non visible items can't be picked up and do not appear when using look.
}

instance Eq Item where
    i1 == i2 = itemName i1 == itemName i2

instance Ord Item where
    compare i1 i2 = compare (itemName i1) (itemName i2)

instance Show Item where
    show item = unlines $ itemDescription item

fishing_rod :: Item
fishing_rod = Item {
    itemName = "fishing rod",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}

cell_key :: Item
cell_key = Item {
    itemName = "cell key",
    itemDescription = ["A rusty key."],
    isVisible = True
}

schema :: Item
schema = Item {
    itemName = "schema",
    itemDescription = [
            "It's a schema of an " ++ colorText Blue "ancient elevator" ++ " that leads to the surface.",
            "There are some parts marked with red circles, maybe a note can explain what they mean."],
    isVisible = True
}

note :: Item
note = Item {
    itemName = "note",
    itemDescription = [
            "I cannot escape them they''ll catch me soon, to whoever finds this note,",
            "here are parts needed to fix the elevator:",
            colorText Green "    - rope",
            colorText Green "    - energy source",
            colorText Green "    - lever",
            "Maybe you''ll have more luck than i did."],
    isVisible = True
}

fish_costume :: Item
fish_costume = Item {
    itemName = "fish costume",
    itemDescription = [],
    isVisible = False
}

sharktooth_necklace :: Item
sharktooth_necklace = Item {
    itemName = "sharktooth necklace",
    itemDescription = [],
    isVisible = False
}

cabinet_key :: Item
cabinet_key = Item {
    itemName = "cabinet key",
    itemDescription = [],
    isVisible = True
}

strawberry_bait :: Item
strawberry_bait = Item {
    itemName = "bait",
    itemDescription = ["'I need to buy this stuff more often', you think to yourself."],
    isVisible = False
}

rope :: Item
rope = Item {
    itemName = "rope",
    itemDescription = ["Long sturdy rope, perfect for lifting heavy machinery."],
    isVisible = False
}

energySource:: Item
energySource = Item {
    itemName = "energy source",
    itemDescription = ["No one here uses them anymore, it''s a relic of the past perfect for an" ++ colorText Blue "ancient elevator"],
    isVisible = False
}

lever :: Item
lever = Item {
    itemName = "lever",
    itemDescription = ["Comically large lever"],
    isVisible = False
}

cake :: Item
cake = Item {
    itemName = "cake",
    itemDescription = ["cake"],
    isVisible = False
}