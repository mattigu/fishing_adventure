module Types.Item where

data Item = Item {
    itemName :: String,
    itemDescription :: String
}

fishing_rod :: Item
fishing_rod = Item {
    itemName = "Fishing rod",
    itemDescription = ""
}