module Types.Person where

data Person = Person {
    personName :: String,
    personDescription :: [String]
} deriving (Eq, Ord)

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
