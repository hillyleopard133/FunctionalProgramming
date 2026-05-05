module Validation
    ( validAnswer
    , validQuestion
    , validQuiz
    , validPaper
    ) where

import Lib
import Data.List (nub)

------------------------------------------------------------
-- ANSWER VALIDATION
------------------------------------------------------------

-- ANSWER INVARIANTS
-- A valid Answer must:
--   * have non-empty answer text

validAnswer :: Answer -> Bool
validAnswer a =
    not (null (answerText a))

------------------------------------------------------------
-- QUESTION VALIDATION
------------------------------------------------------------

-- QUESTION INVARIANTS
-- A valid Question must:
--   * have non-empty question text
--   * belong to a non-empty category
--   * have at least 2 answers
--   * have at least 1 correct answer
--   * have marks > 0
--   * contain only valid answers

validQuestion :: Question -> Bool
validQuestion q =
    not (null (questionText q)) &&
    not (null (category q)) &&
    marks q > 0 &&
    length (answers q) >= 2 &&
    any isCorrect (answers q) &&
    all validAnswer (answers q)

------------------------------------------------------------
-- QUIZ VALIDATION
------------------------------------------------------------

-- QUIZ INVARIANTS
-- A valid Quiz must:
--   * contain at least 1 question
--   * all questions must be valid

validQuiz :: Quiz -> Bool
validQuiz q =
    not (null (quizQuestions q)) &&
    all validQuestion (quizQuestions q)

------------------------------------------------------------
-- PAPER VALIDATION
------------------------------------------------------------

-- PAPER INVARIANTS
-- A valid generated paper must:
--   * not be empty
--   * contain no duplicate questions
--   * contain only valid questions
--   * preserve subset integrity

validPaper :: [Question] -> Bool
validPaper qs =
    not (null qs) &&
    noDuplicates qs &&
    all validQuestion qs &&
    totalMarksPositive qs

noDuplicates :: [Question] -> Bool
noDuplicates qs =
    length names == length (nub names)
  where
    names = map questionName qs

totalMarksPositive :: [Question] -> Bool
totalMarksPositive qs =
    sum (map marks qs) > 0