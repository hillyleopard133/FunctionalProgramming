module Main where

import Lib
import Parser
import RenderMarkdown

main :: IO ()
main = do
    quiz <- parseQuiz "data/arrays-mcq-.xml"

    putStrLn "\n=== QUIZ LOADED ==="
    print quiz

    putStrLn ("\nTotal questions: " ++ show (length (quizQuestions quiz)))

    writeFile "questions.md" (renderQuestionsOnly quiz)
    writeFile "questionsWithAnswers.md" (renderFullQuiz quiz)