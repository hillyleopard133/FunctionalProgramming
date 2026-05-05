module RenderMarkdown
    ( renderQuestionsOnly
    , renderFullQuiz
    ) where

import Lib

------------------------------------------------------------
-- QUESTIONS ONLY
------------------------------------------------------------

renderQuestionsOnly :: Quiz -> String
renderQuestionsOnly quiz =
    "# Quiz Questions\n\n" ++
    concatMap renderQ (zip [1..] (quizQuestions quiz))

renderQ :: (Int, Question) -> String
renderQ (n, q) =
    "## Question " ++ show n ++ " - [" ++ show (marks q) ++ " marks]\n\n" ++
    "**Category:** " ++ category q ++ "\n\n" ++
    questionText q ++ "\n\n" ++
    concatMap (\a -> renderAnswer a ++ "\n") (answers q) ++
    "\n"

------------------------------------------------------------
-- FULL QUIZ (WITH ANSWERS)
------------------------------------------------------------

renderFullQuiz :: Quiz -> String
renderFullQuiz quiz =
    "# Quiz Questions With Answers\n\n" ++
    concatMap renderFullQ (zip [1..] (quizQuestions quiz))

renderFullQ :: (Int, Question) -> String
renderFullQ (n, q) =
    "## Question " ++ show n ++ " - [" ++ show (marks q) ++ " marks]\n\n" ++
    "**Category:** " ++ category q ++ "\n\n" ++
    questionText q ++ "\n\n" ++
    concatMap (\a -> renderAnswerWithFeedback a ++ "\n") (answers q) ++
    "\n"

------------------------------------------------------------
-- ANSWERS
------------------------------------------------------------

renderAnswer :: Answer -> String
renderAnswer a =
    "- " ++ answerText a

renderFeedback :: Answer -> String
renderFeedback a =
    "  _" ++ cleanFeedback (feedback a) ++ "_"

renderAnswerWithFeedback :: Answer -> String
renderAnswerWithFeedback a =
    renderAnswer a ++ "\n" ++ renderFeedback a

------------------------------------------------------------
-- CLEAN FEEDBACK
------------------------------------------------------------

cleanFeedback :: String -> String
cleanFeedback =
    unwords . words