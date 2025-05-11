module Commands.Look where

import Types.State
import Utils.PossiblePaths

look :: State -> IO ()
look state = do
    print(currentLocation state)
    putStrLn("")
    -- putStrLn $ "\ESC[32m\ESC[1m"
    possiblePaths state
    -- putStrLn $ "\ESC[0m"

