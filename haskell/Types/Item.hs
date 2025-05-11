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