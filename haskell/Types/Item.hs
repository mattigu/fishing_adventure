module Types.Item where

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
    isVisible = True
}

rope :: Item
rope = Item {
    itemName = "rope",
    itemDescription = ["Long sturdy rope, perfect for lifting heavy machinery."],
    isVisible = False
}