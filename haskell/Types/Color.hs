module Types.Color where


data Color = Red | Green | Blue | Yellow | Purple | Cyan

colorCode :: Color -> String
colorCode Red    = "\x1b[31m"
colorCode Green  = "\x1b[32m"
colorCode Yellow = "\x1b[33m"
colorCode Blue   = "\x1b[34m"
colorCode Purple   = "\x1b[35m"
colorCode Cyan   = "\x1b[36m"


colorText :: Color -> String -> String
colorText c word = colorCode c ++ word ++ "\x1b[0m"

