module Types.Person where

data Person = Person {
    personName :: String,
    personDescription :: [String]
} deriving (Eq, Ord)


instance Show Person where
    show person = unlines $ personDescription person

cat :: Person
cat = Person {
    personName = "cat",
    personDescription = ["cool cat"]
}

king :: Person
king = Person {
    personName = "king",
    personDescription = ["king"]
}
