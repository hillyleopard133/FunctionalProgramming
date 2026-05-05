module Shuffle
    ( shuffle
    , takeQuestions
    ) where

import Lib
import System.Random
import Data.List (sortBy)
import Data.Ord (comparing)

takeQuestions :: Int -> [Question] -> [Question]
takeQuestions = take

shuffle :: [a] -> IO [a]
shuffle [] = return []
shuffle xs = do
    i <- randomRIO (0, length xs - 1)
    let (front, (a:back)) = splitAt i xs
    rest <- shuffle (front ++ back)
    return (a : rest)