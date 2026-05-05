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
parseQuestion quizCat c =
    let qCat = formatCategory (cleanCategory (resolveCategory quizCat (parseQuestionCategory c)))

        name = clean (firstChild "text" (firstChild "name" c))
        qtxt = clean (firstChild "text" (firstChild "questiontext" c))

        ans =
            map parseAnswer
                (c $/ element (X.Name (T.pack "answer") Nothing Nothing))

        mks = parseMarks c

    in Question
        { questionName = name
        , questionText = qtxt
        , category     = qCat
        , answers      = ans
        , marks        = mks
        }

------------------------------------------------------------
-- MARKS
------------------------------------------------------------

parseMarks :: Cursor -> Int
parseMarks c =
    case c $/ element (X.Name (T.pack "defaultgrade") Nothing Nothing)
           &/ content of
        (x:_) ->
            case reads (T.unpack x) of
                [(n, "")] -> round n
                _         -> 1   --if fails
        [] -> 1                  --if missing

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

parseQuestionCategory :: Cursor -> Maybe String
parseQuestionCategory c =
    case c $// element (X.Name (T.pack "category") Nothing Nothing)
           &/ element (X.Name (T.pack "text") Nothing Nothing)
           &/ content of
        (x:_) -> Just (T.unpack x)
        []    -> Nothing

resolveCategory :: String -> Maybe String -> String
resolveCategory quizCat maybeCat =
    case maybeCat of
        Just c  -> c
        Nothing -> quizCat

cleanCategory :: String -> String
cleanCategory = reverse . takeWhile (/= '/') . reverse

formatCategory :: String -> String
formatCategory = map replaceUnderscore . cleanCategory
  where
    replaceUnderscore '_' = ' '
    replaceUnderscore c   = c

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