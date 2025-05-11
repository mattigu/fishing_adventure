module Main where

-- Polecam "runhaskell Main.hs" do włączenia

import Commands
import Types.State
import Utils.SplitAtWord
import Utils.PrintUtils

introductionText = [
    "Introduction"
    ]

instructionsText = [
    "Available commands are:",
    "",
    "instructions   -- to see these instructions.",
    "take X         -- take item X",
    "use X on Y     -- use item X on some object Y",
    "talk X         -- talk to X",
    "inspect X      -- print a description of X",
    "inventory      -- to see your inventory.",
    "look           -- look around again",
    "quit           -- to end the game and quit.",
    ""
    ]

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
            look newState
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
                    use (unwords before) " " state
                (before, after) -> do
                    print(unwords before)
                    print(unwords after)
                    use (unwords before) (unwords after) state
            gameLoop state

        ["inventory"] -> do
            showInventory state
            gameLoop state

        ["instructions"] -> do
            printInstructions
            gameLoop state

        ("talk" : name) -> do
            talk (unwords name) state
            gameLoop state

        ("inspect" : name) -> do
            inspect (unwords name) state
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

