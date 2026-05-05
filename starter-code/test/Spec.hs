{-# LANGUAGE OverloadedStrings #-}

module Main where

import Test.QuickCheck
import Test.QuickCheck.Monadic

import Lib
import PaperGen

------------------------------------------------------------
-- ARBITRARY INSTANCES
------------------------------------------------------------

instance Arbitrary PaperSpec where
    arbitrary = do
        qc <- choose (1, 20)
        tm <- choose (qc, qc * 3)

        let cats =
                [ "Primitive and Object Arrays"
                , "Methods and Driver"
                ]

        minReqs <- listOf $ do
            c <- elements cats
            n <- choose (0, 5)
            return (c, n)

        return PaperSpec
            { questionCount = qc
            , totalMarks = tm
            , categoryMinimum = minReqs
            }


------------------------------------------------------------
-- QUESTION GENERATOR
------------------------------------------------------------

instance Arbitrary Question where
    arbitrary = do
        n <- arbitrary
        c <- elements
            [ "Primitive and Object Arrays"
            , "Methods and Driver"
            ]
        return Question
            { questionName = "Q" ++ show (n :: Int)
            , questionText = "dummy question"
            , category     = c
            , answers      = []
            , marks        = 1
            }

------------------------------------------------------------
-- QUIZ GENERATOR
------------------------------------------------------------

instance Arbitrary Quiz where
    arbitrary = do
        cat <- elements
            [ "Primitive and Object Arrays"
            , "Methods and Driver"
            ]

        qs <- listOf arbitrary

        return Quiz
            { quizCategory  = cat
            , quizQuestions = qs
            }

------------------------------------------------------------
-- HELPERS
------------------------------------------------------------

sameQuestion :: Question -> Question -> Bool
sameQuestion a b =
    questionName a == questionName b

inPool :: Question -> [Question] -> Bool
inPool q pool = any (sameQuestion q) pool

------------------------------------------------------------
-- PROPERTY 1
------------------------------------------------------------

prop_questionCount :: PaperSpec -> Quiz -> Property
prop_questionCount spec quiz = monadicIO $ do
    result <- run (generatePaper spec quiz)
    case result of
        Left _ -> assert True
        Right q ->
            assert (length (quizQuestions q) == questionCount spec)

------------------------------------------------------------
-- PROPERTY 2
------------------------------------------------------------

prop_nonEmptyOnSuccess :: PaperSpec -> Quiz -> Property
prop_nonEmptyOnSuccess spec quiz = monadicIO $ do
    result <- run (generatePaper spec quiz)
    case result of
        Left _ -> assert True
        Right q ->
            assert (not (null (quizQuestions q)))

------------------------------------------------------------
-- PROPERTY 3
------------------------------------------------------------

prop_questionsFromQuiz :: PaperSpec -> Quiz -> Property
prop_questionsFromQuiz spec quiz = monadicIO $ do
    result <- run (generatePaper spec quiz)
    case result of
        Left _ -> assert True
        Right q ->
            let pool = quizQuestions quiz
                qs   = quizQuestions q
            in assert (all (`inPool` pool) qs)

------------------------------------------------------------
-- PROPERTY 4
------------------------------------------------------------

prop_categoryMinimums :: PaperSpec -> Quiz -> Property
prop_categoryMinimums spec quiz = monadicIO $ do
    result <- run (generatePaper spec quiz)
    case result of
        Left _ -> assert True
        Right q ->
            let qs = quizQuestions q
                mins = categoryMinimum spec

                countCat c =
                    length (filter (\x -> category x == c) qs)

                ok (c, n) =
                    countCat c >= n

            in assert (all ok mins)

------------------------------------------------------------
-- MAIN
------------------------------------------------------------

main :: IO ()
main = do
    putStrLn "Running QuickCheck properties..."

    quickCheck prop_questionCount
    quickCheck prop_nonEmptyOnSuccess
    quickCheck prop_questionsFromQuiz
    quickCheck prop_categoryMinimums