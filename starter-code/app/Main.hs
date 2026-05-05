module Main where

import Lib
import Parser
import RenderMarkdown
import Shuffle

main :: IO ()
main = do
    quiz <- parseQuiz "data/arrays-mcq-.xml"

    putStrLn "\n=== QUIZ LOADED ==="
    print quiz

    putStrLn ("\nTotal questions: " ++ show (length (quizQuestions quiz)))

    writeFile "questions.md" (renderQuestionsOnly quiz)
    writeFile "questionsWithAnswers.md" (renderFullQuiz quiz)

    ------------------------------------------------------------
    -- SHUFFLE FULL QUIZ
    ------------------------------------------------------------
    shuffledQs <- shuffle (quizQuestions quiz)
    let shuffledQuiz = quiz { quizQuestions = shuffledQs }

    writeFile "shuffledAll.md" (renderQuestionsOnly shuffledQuiz)

    ------------------------------------------------------------
    -- TAKE SUBSET 
    ------------------------------------------------------------
    shuffledQs <- shuffle (quizQuestions quiz)
    let subset = take 5 shuffledQs
    let subsetQuiz = quiz { quizQuestions = subset }

    writeFile "shuffled5.md" (renderQuestionsOnly subsetQuiz)