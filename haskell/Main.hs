module Main where

-- Polecam "runhaskell Main.hs" do włączenia

import Commands
import Types.State
import Utils.SplitAtWord

introductionText = [
    "Introduction"
    ]

instructionsText = [
    "Available commands are:",
    "",
    "instructions   -- to see these instructions.",
    "take X         -- take item X",
    "inventory      -- to see your inventory.",
    "look           -- look around again",
    "quit           -- to end the game and quit.",
    ""
    ]

-- print strings from list in separate lines
printLines :: [String] -> IO ()
printLines xs = putStr (unlines xs)

printIntroduction = printLines introductionText
printInstructions = printLines instructionsText

readCommand :: IO [String]
readCommand = do
    putStr "> "
    xs <- getLine
    return (words xs)


-- note that the game loop may take the game state as
-- an argument, eg. gameLoop :: State -> IO ()
gameLoop :: State -> IO ()
gameLoop state = do
    cmd <- readCommand
    case cmd of
        [direction] | elem direction ["w", "e", "s", "n", "u", "d"] -> do
            newState <- go direction state
            gameLoop newState

        ("take" : name) -> do
            newState <- takeItem (unwords name) state
            gameLoop newState

        ["look"] -> do
            look state
            gameLoop state

        ("use" : xs) -> do
            case splitAtWord "on" xs of
                (before, []) -> do -- no word "on" - use on single item
                    print(unwords before)
                (before, after) -> do
                    print(unwords before)
                    print(unwords after)
            gameLoop state

        ["inventory"] -> do
            showInventory state
            gameLoop state

        ["instructions"] -> do
            printInstructions
            gameLoop state

        ["quit"] -> do
            return ()

        _ -> do
            printLines ["Unknown command.", ""]
            gameLoop state



main = do
    printIntroduction
    printInstructions
    state <- initState
    gameLoop state

