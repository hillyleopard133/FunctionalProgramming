{-# LANGUAGE OverloadedStrings #-}

module Parser
    ( parseQuiz
    ) where

import Lib
import Text.XML
import Text.XML.Cursor
import qualified Data.Text as T
import qualified Text.XML as X

------------------------------------------------------------
-- HELPERS
------------------------------------------------------------

getText :: Cursor -> String
getText c = T.unpack $ T.concat (c $// content)

firstChild :: String -> Cursor -> Cursor
firstChild tag c =
    case c $/ element (X.Name (T.pack tag) Nothing Nothing) of
        (x:_) -> x
        []    -> c

stripTags :: String -> String
stripTags [] = []
stripTags ('<':xs) = stripTags (drop 1 (dropWhile (/= '>') xs))
stripTags (x:xs) = x : stripTags xs

decode :: String -> String
decode [] = []
decode ('&':'l':'t':';':xs) = '<' : decode xs
decode ('&':'g':'t':';':xs) = '>' : decode xs
decode (x:xs) = x : decode xs

clean :: Cursor -> String
clean = decode . stripTags . getText

------------------------------------------------------------
-- ANSWERS
------------------------------------------------------------

parseAnswer :: Cursor -> Answer
parseAnswer c =
    let txt = clean (firstChild "text" c)
        fb  = clean (firstChild "feedback" c)

        ok =
            T.concat (c $| attribute (X.Name (T.pack "fraction") Nothing Nothing))
            == "100"

    in Answer
        { answerText = txt
        , isCorrect  = ok
        , feedback   = fb
        }

------------------------------------------------------------
-- QUESTIONS
------------------------------------------------------------

parseQuestion :: String -> Cursor -> Question
parseQuestion cat c =
    let name = clean (firstChild "text" (firstChild "name" c))
        qtxt = clean (firstChild "text" (firstChild "questiontext" c))

        ans =
            map parseAnswer
                (c $/ element (X.Name (T.pack "answer") Nothing Nothing))

    in Question
        { questionName = name
        , questionText = qtxt
        , category     = cat
        , answers      = ans
        , marks        = 1
        }

------------------------------------------------------------
-- CATEGORY
------------------------------------------------------------

parseCategory :: Cursor -> String
parseCategory c =
    case c $// element (X.Name (T.pack "category") Nothing Nothing)
           &/ element (X.Name (T.pack "text") Nothing Nothing)
           &/ content of
        (x:_) -> T.unpack x
        []    -> "Unknown"

------------------------------------------------------------
-- MAIN PARSER
------------------------------------------------------------

parseQuiz :: FilePath -> IO Quiz
parseQuiz path = do
    doc <- Text.XML.readFile def path
    let cursor = fromDocument doc

    let cat = parseCategory cursor

    let questions =
            cursor $// element (X.Name (T.pack "question") Nothing Nothing)
            >=> attributeIs "type" "multichoice"

    let parsed = map (parseQuestion cat) questions

    return Quiz
        { quizCategory  = cat
        , quizQuestions = parsed
        }