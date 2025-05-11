module Commands.Look where

import Types.State
import Utils.PossiblePaths

look :: State -> IO ()
look state = do
    print(currentLocation state)
    possiblePaths state
    -- putStrLn $ "\ESC[0m"

