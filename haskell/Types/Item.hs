module Types.Item where

data Item = Item {
    itemName :: String,
    itemDescription :: [String],
    isVisible :: Bool -- Non visible items can't be picked up and do not appear when using look.
} deriving (Eq, Ord)

instance Show Item where
    show item = unlines $ itemDescription item

fishing_rod :: Item
fishing_rod = Item {
    itemName = "fishing rod",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}

rope :: Item
rope = Item {
    itemName = "rope",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}

energySource:: Item
energySource = Item {
    itemName = "energySource",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}

lever :: Item
lever = Item {
    itemName = "lever",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}

sharkneck :: Item
sharkneck = Item {
    itemName = "Sharktooth necklace",
    itemDescription = ["Your trusty fishing rod. You''ll need it today."],
    isVisible = True
}