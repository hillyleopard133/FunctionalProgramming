module Main where

import Lib
import Parser
import RenderMarkdown
import Shuffle
import Validation

main :: IO ()
main = do
    quiz <- parseQuiz "data/arrays-mcq-.xml"

    if not (validQuiz quiz)
    then error "Invalid quiz loaded from XML"
    else return ()

    putStrLn "\n=== QUIZ LOADED ==="
    print quiz

    putStrLn ("\nTotal questions: " ++ show (length (quizQuestions quiz)))

    ------------------------------------------------------------
    -- RENDER QUIZ
    ------------------------------------------------------------

    writeFile "questions.md" (renderQuestionsOnly quiz)
    writeFile "questionsWithAnswers.md" (renderFullQuiz quiz)

    ------------------------------------------------------------
    -- SHUFFLE FULL QUIZ
    ------------------------------------------------------------
    shuffledQs <- shuffle (quizQuestions quiz)
    let shuffledQuiz = quiz { quizQuestions = shuffledQs }

    if not (validPaper (quizQuestions shuffledQuiz))
    then error "Invalid shuffled paper generated"
    else return ()

    writeFile "shuffledAll.md" (renderQuestionsOnly shuffledQuiz)

    ------------------------------------------------------------
    -- TAKE SUBSET 
    ------------------------------------------------------------
    shuffledQs <- shuffle (quizQuestions quiz)
    let subset = take 5 shuffledQs

    if not (validPaper subset)
        then error "Invalid subset"
        else return ()

    let subsetQuiz = quiz { quizQuestions = subset }

    writeFile "shuffled5.md" (renderQuestionsOnly subsetQuiz)

    shuffledQs <- shuffle (quizQuestions quiz)
    let subset = take 8 shuffledQs

    if not (validPaper subset)
        then error "Invalid subset"
        else return ()

    let subsetQuiz = quiz { quizQuestions = subset }

    writeFile "shuffled8.md" (renderQuestionsOnly subsetQuiz)