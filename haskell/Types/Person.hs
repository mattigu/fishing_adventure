module Types.Person where

data Person = Person {
    personName :: String,
    personDescription :: [String]
} deriving (Eq, Ord)

cat :: Person
cat = Person {
    personName = "cat",
    personDescription = ["cool cat"]
}
