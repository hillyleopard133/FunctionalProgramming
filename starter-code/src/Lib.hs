module Lib
    ( Quiz(..)
    , Question(..)
    , Answer(..)
    ) where

data Quiz = Quiz
    { quizCategory  :: String
    , quizQuestions :: [Question]
    } deriving (Show)

data Question = Question
    { questionName :: String
    , questionText :: String
    , category     :: String
    , answers      :: [Answer]
    , marks        :: Int
    } deriving (Show)

data Answer = Answer
    { answerText :: String
    , isCorrect  :: Bool
    , feedback   :: String
    } deriving (Show)