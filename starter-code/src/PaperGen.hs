module PaperGen
    ( generatePaper
    ) where

import Lib
import Shuffle
import Data.List (groupBy, sortOn)
import Data.Function (on)

------------------------------------------------------------
-- GENERATION
------------------------------------------------------------

generatePaper :: PaperSpec -> Quiz -> IO (Either String Quiz)
generatePaper spec quiz = tryGenerate 100
  where
    tryGenerate 0 = return (Left "Failed to generate valid paper after multiple attempts")

    tryGenerate n = do
        shuffled <- shuffle (quizQuestions quiz)

        let subset = take (questionCount spec) shuffled

        if not (validLength spec subset)
            then tryGenerate (n - 1)

        else if not (validMarks spec subset)
            then tryGenerate (n - 1)

        else if not (validCategories spec subset)
            then tryGenerate (n - 1)

        else
            return (Right (quiz { quizQuestions = subset }))

------------------------------------------------------------
-- VALIDATION 
------------------------------------------------------------

-- checks correct number of questions selected
validLength :: PaperSpec -> [Question] -> Bool
validLength spec qs =
    length qs == questionCount spec


-- checks total marks requirement
validMarks :: PaperSpec -> [Question] -> Bool
validMarks spec qs =
    sum (map marks qs) >= totalMarks spec


-- checks category minimum constraints
validCategories :: PaperSpec -> [Question] -> Bool
validCategories spec qs =
    all (\(cat, minCount) ->
            countCategory cat qs >= minCount
        ) (categoryMinimum spec)


------------------------------------------------------------
-- HELPERS
------------------------------------------------------------

countCategory :: String -> [Question] -> Int
countCategory cat qs =
    length (filter (\q -> category q == cat) qs)