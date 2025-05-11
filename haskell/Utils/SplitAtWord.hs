module Utils.SplitAtWord where

splitAtWord :: Eq a => a -> [a] -> ([a], [a])
splitAtWord word xs = (before, drop 1 after)
    where
    (before, after) = break (== word) xs