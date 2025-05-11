module Types.Object where


data Object = Object {
    objectName :: String,
    objectDescription :: [String]
} deriving (Eq, Ord)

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