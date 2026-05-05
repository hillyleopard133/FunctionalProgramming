module Main where

import Lib
import Parser
import RenderMarkdown
import Shuffle
import Validation
import PaperGen

main :: IO ()
main = do
    quiz <- parseQuiz "data/arrays-mcq-.xml"
    --quiz <- parseQuiz "data/methods-and-driver.xml"

    if not (validQuiz quiz)
    then error "Invalid quiz loaded from XML"
    else return ()

    putStrLn "\n=== QUIZ LOADED ==="
    print quiz

    putStrLn ("\nTotal questions: " ++ show (length (quizQuestions quiz)))

    ------------------------------------------------------------
    -- RENDER QUIZ
    ------------------------------------------------------------

    writeFile "markdown/questions.md" (renderQuestionsOnly quiz)
    writeFile "markdown/questionsWithAnswers.md" (renderFullQuiz quiz)

    ------------------------------------------------------------
    -- SHUFFLE FULL QUIZ
    ------------------------------------------------------------
    shuffledQs <- shuffle (quizQuestions quiz)
    let shuffledQuiz = quiz { quizQuestions = shuffledQs }

    if not (validPaper (quizQuestions shuffledQuiz))
    then error "Invalid shuffled paper generated"
    else return ()

    writeFile "markdown/shuffledAll.md" (renderQuestionsOnly shuffledQuiz)

    ------------------------------------------------------------
    -- TAKE SUBSET 
    ------------------------------------------------------------
    shuffled5 <- shuffle (quizQuestions quiz)
    let subset5 = take 5 shuffled5

    if not (validPaper subset5)
        then error "Invalid subset"
        else return ()

    let subsetQuiz5 = quiz { quizQuestions = subset5 }

    writeFile "markdown/shuffled5.md" (renderQuestionsOnly subsetQuiz5)

    shuffled8 <- shuffle (quizQuestions quiz)
    let subset8 = take 8 shuffled8

    if not (validPaper subset8)
        then error "Invalid subset"
        else return ()

    let subsetQuiz8 = quiz { quizQuestions = subset8 }

    writeFile "markdown/shuffled8.md" (renderQuestionsOnly subsetQuiz8)

    ------------------------------------------------------------
    -- PAPER GENERATION
    ------------------------------------------------------------

    let spec = PaperSpec
            { questionCount = 5
            , totalMarks = 5
            , categoryMinimum = [("Primitive and Object Arrays", 3)]
            }

    result <- generatePaper spec quiz

    case result of
        Left err -> putStrLn ("FAILED: " ++ err)
        Right q  -> writeFile "markdown/paper.md" (renderQuestionsOnly q)


    let failureSpec = PaperSpec
            { questionCount = 5
            , totalMarks = 5
            , categoryMinimum = [("Primitive and Object Arrays", 6)]
            }

    result <- generatePaper failureSpec quiz

    case result of
        Left err ->  writeFile "markdown/failurePaper.md" ("# FAILED PAPER\n\n## Error\n" ++ err)
        Right q  -> writeFile "markdown/failurePaper.md" (renderQuestionsOnly q)