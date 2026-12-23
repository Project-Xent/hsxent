{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Common
  ( pageHeader
  , example
  , output
  , cardOf
  , demo
  , plain
  , category
  , label
  , blurb
  , isCategory
  , navItems
  , search
  , find
  , fixed
  , shown
  , hex8
  , pad
  , picked
  , pluralS
  ) where

import qualified Data.Char as C
import Data.List (foldl')
import qualified Data.Maybe as M
import qualified Data.Text as T
import Data.Word (Word32)
import GalleryPages
import Numeric (showFFloat, showHex)
import Xent.Prelude

pageHeader :: Text -> Text -> El msg
pageHeader title body =
  column [gap 8] [text title [fontsize 28, fontweight #semiBold], text body [fontsize 13]]

example :: Text -> El msg -> El msg
example caption content = column [gap 8, items #stretch] [text caption [fontsize 14], content]

output :: Text -> El msg
output value =
  column [gap 4, w 260] [text "Output:" [fontsize 12, fontweight #semiBold], text value [fontsize 14]]

cardOf :: [El msg] -> El msg
cardOf = card []

demoWith :: [El msg] -> Maybe Text -> El msg
demoWith controls out =
  card
    [items #stretch, fill True]
    [ row
        [gap 16, items #center, justify #spaceBetween, fill True, wrap #wrap]
        (row [gap 16, items #center, wrap #wrap] controls : maybe [] (\o -> [output o]) out)
    ]

demo :: [El msg] -> Text -> El msg
demo controls out = demoWith controls (Just out)

plain :: [El msg] -> El msg
plain controls = demoWith controls Nothing

entryOf :: Page -> Entry
entryOf p = entries !! fromEnum p

label :: Page -> Text
label = M.fromMaybe "" . entryLabel . entryOf

blurb :: Page -> Text
blurb = entryBlurb . entryOf

isCategory :: Page -> Bool
isCategory p = T.isPrefixOf "PageCat" (T.pack (show p))

category :: Page -> El msg
category p =
  column
    [gap 20, items #stretch]
    [pageHeader (label p) (blurb p), text "Expand this group in the navigation pane to pick a control." [fontsize 13]]

navItems :: [NavItem NavKind BadgeMode]
navItems = [(navItem (entryKind e) "") {navIcon = entryIcon e, navLabel = entryLabel e} | e <- entries]

normalize :: Text -> Text
normalize = T.map C.toLower . T.filter (\c -> C.isAscii c && C.isAlphaNum c)

rankOf :: Text -> Text -> Int
rankOf query t
  | T.null found = 0
  | not (T.null before) = 1
  | k == query = 3
  | otherwise = 2
  where
    k = normalize t
    (before, found) = T.breakOn query k

rank :: Text -> Page -> Int
rank query p = foldl' (\best t -> if rankOf query t > best then rankOf query t else best) 0 names
  where
    names = M.maybeToList (entryLabel (entryOf p)) ++ [a | (ap, a) <- aliases, ap == p]

labelled :: [Entry]
labelled = [e | e <- entries, M.isJust (entryLabel e)]

search :: Text -> [Text]
search q
  | T.null k = []
  | otherwise = take 8 [l | want <- [3, 2, 1], e <- labelled, rank k (entryPage e) == want, Just l <- [entryLabel e]]
  where
    k = normalize q

find :: Text -> Maybe Page
find q
  | T.null k = Nothing
  | otherwise = case [entryPage e | e <- labelled, rank k (entryPage e) == 3] of
      (p : _) -> Just p
      [] -> case [entryPage e | e <- labelled, rank k (entryPage e) > 0] of
        [p] -> Just p
        _ -> Nothing
  where
    k = normalize q

fixed :: RealFloat a => Int -> a -> Text
fixed n x = T.pack (showFFloat (Just n) x "")

shown :: Show a => a -> Text
shown = T.pack . show

hex8 :: Word32 -> Text
hex8 w = T.toUpper (T.justifyRight 8 '0' (T.pack (showHex w "")))

pad :: Int -> Int -> Text
pad n v = T.justifyRight n '0' (shown v)

picked :: [Text] -> Int -> Text
picked xs i
  | i >= 0 && i < length xs = "Selected: " <> (xs !! i)
  | otherwise = "Nothing selected yet"

pluralS :: Int -> Text
pluralS n = if n == 1 then "" else "s"
