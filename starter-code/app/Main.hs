module Main where

import Lib
import Parser
import Quiz

main :: IO ()
main = do
    result <- parseQuiz "data/arrays-mcq-.xml"

    putStrLn "\n=== QUIZ LOADED ==="
    print result

    putStrLn ("\nTotal questions: " ++ show (countQuestions result))
    putStrLn ("MCQs: " ++ show (countMCQ result))