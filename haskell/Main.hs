module Main where

-- Polecam "runhaskell Main.hs" do włączenia

import Commands
import Types.State
import Utils.SplitAtWord
import Utils.PrintUtils

introductionText = [
    "You wake up with the sun shining on your face. Your cat is still sleeping, curled up in the blanket beside you.",
    "It''s time to get ready and go fishing."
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
    "say X          -- say something(X)",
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
                    newState <- use (unwords before) " " state
                    gameLoop newState
                (before, after) -> do
                    newState <- use (unwords before) (unwords after) state
                    gameLoop newState

        ["inventory"] -> do
            showInventory state
            gameLoop state

        ["instructions"] -> do
            printInstructions
            gameLoop state

        ("say" : what) -> do
            newState <- say (unwords what) state
            gameLoop newState

        ("talk" : name) -> do
            newState <- talk (unwords name) state
            gameLoop newState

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
    putStrLn ""
    printInstructions
    state <- initState
    gameLoop state

