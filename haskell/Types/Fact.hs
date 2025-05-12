module Types.Fact where

import qualified Data.Set as Set
import qualified Data.Coerce as Coerce

data Fact = WentFishing | WearingCostume | SaidShark | CellUnlocked | GotNecklace | CabinetUnlocked | TriedFishingLever deriving (Eq, Ord, Show)

newtype Facts = Facts (Set.Set Fact)

instance Show Facts where
    show (Facts f) = show f

addFact :: Fact -> Facts -> Facts
addFact = Coerce.coerce Set.insert

isFactTrue :: Fact -> Facts -> Bool
isFactTrue = Coerce.coerce Set.member