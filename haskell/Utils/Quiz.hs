module Utils.Quiz where

import System.IO
import Data.Char (toLower)
import System.Exit

quiz :: IO ()
quiz = do
  putStrLn "\"Let's start with a simple one shall we?\""
  question 1
    "What is currently the biggest enemy of fishkind?"
    [('a', "Octopuses"), ('b', "Starfish"), ('c', "Birds"), ('d', "Sharks")]
    'd'

  putStrLn "\n\"Now let's see how much attention you've paid to our locals...\""
  question 2
    "What is fishkind's favorite bait flavor?"
    [('a', "Seaweed"), ('b', "Banana"), ('c', "Strawberry"), ('d', "Apple")]
    'c'

  putStrLn "\n\"Now lastly, something about our history...\""
  question 3
    "What symbol do fishkind heroes and warriors wear?"
    [('a', "A Coral Cane"), ('b', "A Seaweed Crown"), ('c', "Mantle"), ('d', "A Sharktooth necklace")]
    'd'

  kingEnding


question :: Int -> String -> [(Char, String)] -> Char -> IO ()
question num text options correct = do
    putStrLn $ show num ++ ". " ++ text
    mapM_ (\(key, desc) -> putStrLn $ key : ") " ++ desc) options
    putStr "> "
    hFlush stdout
    input <- getLine
    let answer = map toLower input
    if length answer == 1 && head answer `elem` map fst options
        then if head answer == correct
             then return ()
             else failQuiz
        else do
            putStrLn "Invalid choice. Try again."
            question num text options correct

failQuiz :: IO ()
failQuiz = do
  mapM_ putStrLn failQuizLines
  exitSuccess

failQuizLines :: [String]
failQuizLines =
  [ ""
  , "The court gasps. The King slams his trident. \"Wrong.\""
  , "You have just forfeited your final chance at salvation."
  , "The King's trident starts emanating light. You can feel your body change."
  , "You can feel your lungs collapsing, holes opening up on your neck."
  , "You lose your fingers and feet. You have now become a fish."
  , "\"How does it feel becoming something you've hunted for so long! Enjoy the rest of your life in this kingdom!\""
  , "You have lost, there is nothing to do now but spend the rest of your life as a fish..."
  , "THE END - Bad ending"
  ]


kingEnding :: IO ()
kingEnding = do
  mapM_ putStrLn kingEndingLines
  exitSuccess

kingEndingLines :: [String]
kingEndingLines =
  [ ""
  , "\"Impressive\" - the king nods."
  , "\"But still don’t you think just letting you off the hook for that would be taking it too far?\""
  , "The king seems to be pondering about your fate, suddenly, an idea comes to your mind:"
  , "\"Over the years, I haven’t just caught fish, but SHARKS too! I can be useful to you..."
  , "...If you let me go, I’ll catch sharks exclusively! Wouldn’t that help you too?\""
  , "The king seems troubled by your proposal."
  , "\"You raise a good point, but still you’ve committed grave crimes against our kind."
  , "You are to catch sharks exclusively and provide this kingdom with a weekly 10 kilograms of strawberry bait. Understood?\""
  , "The king looks at you sternly."
  , "\"Yes!\" — you answer with fear."
  , "\"Good. Remember, break the agreement and we’ll find you. Next time there won’t be a second chance.\""
  , "The king calls for a carriage that brings you straight to the surface."
  , "You get to the land safely. You finally return to your home and fall into your bed like a log."
  , ""
  , "So, when are we going fishing next?"
  , "THE END - King ending"
  ]
