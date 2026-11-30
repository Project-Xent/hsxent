{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Listview (page) where

import qualified Data.Char as C
import qualified Data.Text as T
import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import Xent.Attr (groups, mode, names, rectsel, virtualItems)

data State = State Int Int

data Msg = Select Int | Multi Int

firstNames, lastNames, wordList :: [Text]
firstNames = ["Ada", "Grace", "Alan", "Edsger", "Donald", "Barbara", "John", "Ken", "Dennis", "Bjarne", "Anders", "Lin"]
lastNames = ["Lovelace", "Hopper", "Turing", "Dijkstra", "Knuth", "Liskov", "Backus", "Thompson", "Ritchie", "Stroustrup", "Hejlsberg", "Xu"]
wordList =
  [ "layout", "measures", "every", "realized", "row", "while", "the", "rest", "of", "the", "list", "uses", "an"
  , "average", "so", "scrolling", "stays", "smooth", "even", "when", "heights", "vary"
  ]

contactGroups :: [Int]
contactGroups = [if i `mod` 9 == 8 then 0 else 2 + (i * 7) `mod` 11 | i <- [0 .. 25]]

contactGroup :: Int -> Int
contactGroup index = go 0 index contactGroups
  where
    go _ _ [] = 25
    go g rem' (size : rest)
      | rem' < size = g
      | otherwise = go (g + 1) (rem' - size) rest

contactNames :: [Text]
contactNames =
  [ T.singleton (C.chr (C.ord 'A' + contactGroup i)) <> ". " <> (firstNames !! (i `mod` length firstNames)) <> " (#" <> shown i <> ")"
  | i <- [0 .. P.min (sum contactGroups) 256 - 1]
  ]

update :: Msg -> State -> State
update (Select i) (State _ m) = State i m
update (Multi i) (State s _) = State s i

listRow :: Int -> El msg
listRow i =
  row
    [gap 12]
    [text (shown i) [w 64, fontsize 12], text ((firstNames !! (i `mod` 12)) <> " " <> (lastNames !! ((i `div` 7) `mod` 12))) []]

noteText :: Int -> Text
noteText index = T.unwords [wordList !! ((index + i * 5) `mod` length wordList) | i <- [0 .. 3 + (index * 7) `mod` 41 - 1]] <> "."

noteRow :: Int -> El msg
noteRow i =
  column [gap 2, py 8, items #stretch] [text ("Note " <> shown i) [fontweight #semiBold], text (noteText i) [fontsize 13]]

contactHeader :: Int -> El msg
contactHeader g = text (T.singleton (C.chr (C.ord 'A' + g))) []

contactRow :: Int -> El msg
contactRow i = text (contactNames !! i) []

view :: State -> El Msg
view (State s multi) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ListView" "A virtualized list: 100,000 rows, but only the viewport's worth of controls exist. Scrolling recycles rows in place."
    , example "Click a row to select it." $
        column
          [gap 12, items #stretch]
          [ list [h 420, itemh 40, sel s, onSelect Select, virtualItems 100000 listRow] []
          , text (if s >= 0 then "Selected row: " <> shown s else "Nothing selected yet.") [fontsize 13]
          ]
    , example "SelectionMode Extended: Ctrl+click toggles, Shift+click ranges, Ctrl+A selects all. Drag from the empty area below the rows to box-select; Ctrl inverts, Shift extends." $
        column
          [gap 12, items #stretch]
          [ list [h 600, itemh 40, mode #extended, rectsel True, onSelect Multi, virtualItems 12 listRow] []
          , text (if multi >= 0 then "Lead selection: row " <> shown multi else "Selection is control-retained; the lead index posts here.") [fontsize 13]
          ]
    , example "Variable-height rows: 10,000 notes measured as they are realized; resize the window to rewrap." $
        list [h 360, sel (-1), virtualItems 10000 noteRow] []
    , example "Grouped with sticky headers: the current group's header stays pinned until the next one pushes it out." $
        list [h 360, sel (-1), groups contactGroups contactHeader, names contactNames, virtualItems 0 contactRow] []
    ]

page :: PageDef
page = PageDef (State (-1) (-1)) update view
