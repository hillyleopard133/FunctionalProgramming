module Quiz
    ( countQuestions
    , countMCQ
    ) where
        
import Lib

countQuestions :: Quiz -> Int
countQuestions q = length (quizQuestions q)

countMCQ :: Quiz -> Int
countMCQ q = length [x | x <- quizQuestions q]