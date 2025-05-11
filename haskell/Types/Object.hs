module Types.Object where


data Object = Object {
    objectName :: String,
    objectDescription :: [String]
} deriving (Eq, Ord)

instance Show Object where
    show obj = unlines $ objectDescription obj

hole :: Object
hole = Object {
    objectName = "hole",
    objectDescription = ["hole"]
}

water :: Object
water = Object {
    objectName = "water",
    objectDescription = ["water"]
}