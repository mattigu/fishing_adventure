module Types.State where

import Types.Location

import qualified Data.Map as Map

data State = State {
    i_am_at :: Location
    -- items list or separate inventory type
}

initState :: IO State
initState = do
    let startLocation = home

    return State {
        i_am_at = startLocation
    }
