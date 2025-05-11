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
    personDescription = ["It''s an orange cat. It may be a dummy but you still love it."]
}

guard :: Person
guard = Person {
    personName = "guard",
    personDescription = [
    "It seems to be a pufferfish warrior. You wonder how large he gets when fighting.",
    "A key hangs on his fin. He seems very anxious, maybe you could say something to distract him."]
}

king :: Person
king = Person {
    personName = "king",
    personDescription = ["king"]
}

shady_dealer :: Person
shady_dealer = Person {
    personName = "shady dealer",
    personDescription = [
    "Looking at this fish gives you feeling of uneasiness.",
    "She has wide uncanny smile and smears of what seems to be cake on her face.",
    "You begin to wonder if the food is fish''s or from fish."]
}