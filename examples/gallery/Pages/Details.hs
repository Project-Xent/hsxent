{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Details (page) where

import qualified Data.List as L
import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (sort, trim, virtualItems)

data State = State
  { sortCol :: Int
  , descending :: Bool
  , colOrder :: [Int]
  , widths :: [Float]
  }

data Msg = Sort Int | Resize Int Float | Fit Int | Reorder Int Int

headers :: [Text]
headers = ["Name", "Date modified", "Type", "Size"]

dataRows :: [([Text], Int)]
dataRows =
  [ (["Assets", "2026/10/02 14:21", "File folder", ""], -1)
  , (["Builds", "2026/11/12 09:03", "File folder", ""], -1)
  , (["design-notes.md", "2026/11/14 22:47", "Markdown Source", "18 KB"], 18)
  , (["gallery.png", "2026/09/30 11:15", "PNG File", "412 KB"], 412)
  , (["installer.exe", "2026/11/15 08:30", "Application", "818 KB"], 818)
  , (["LICENSE", "2026/08/14 10:00", "File", "1 KB"], 1)
  , (["notes.txt", "2026/07/21 16:42", "Text Document", "3 KB"], 3)
  , (["palette.json", "2026/10/18 13:05", "JSON Source File", "6 KB"], 6)
  , (["release.zip", "2026/11/14 23:59", "Compressed Folder", "1,154 KB"], 1154)
  , (["roadmap.docx", "2026/06/02 09:12", "Microsoft Word Doc", "54 KB"], 54)
  , (["screenshot-2.png", "2026/11/01 20:40", "PNG File", "980 KB"], 980)
  , (["theme.xaml", "2026/05/11 18:27", "XAML File", "22 KB"], 22)
  ]

cellPad :: Float
cellPad = 8

fitWidth :: Int -> Float
fitWidth col = fromIntegral (maximum (T.length (headers !! col) : [T.length (cells !! col) | (cells, _) <- dataRows])) * 7 + 36 + 12

setAt :: Int -> a -> [a] -> [a]
setAt i v xs = [if n == i then v else x | (n, x) <- zip [0 ..] xs]

update :: Msg -> State -> State
update (Sort c) s = s {descending = if sortCol s == c then not (descending s) else False, sortCol = c}
update (Resize c v) s = s {widths = setAt c v (widths s)}
update (Fit c) s = s {widths = setAt c (fitWidth c) (widths s)}
update (Reorder c to) s
  | c `elem` colOrder s && to >= 0 && to < 4 = s {colOrder = L.take to rest ++ [c] ++ L.drop to rest}
  | otherwise = s
  where
    rest = filter (/= c) (colOrder s)

sortedRows :: State -> [[Text]]
sortedRows s = map fst (applyOrder (L.sortOn key dataRows))
  where
    key (cells, size) = if sortCol s == 3 then (size, "") else (0, cells !! sortCol s)
    applyOrder = if descending s then reverse else id

column' :: State -> Int -> El Msg
column' s c =
  colitem
    (headers !! c)
    [ w (widths s !! c)
    , sort (if sortCol s /= c then #none else if descending s then #descending else #ascending)
    , onInvoke (Sort c)
    , onResize (Resize c)
    , onFit (Fit c)
    , onReorder (Reorder c)
    ]

detailsRow :: State -> [[Text]] -> Int -> El msg
detailsRow s rows index =
  row
    [items #center]
    [ text ((rows !! index) !! c) [w (widths s !! c - cellPad), ml cellPad, fontsize (if c > 0 then 12 else 14), textwrap False, trim #char]
    | c <- colOrder s
    ]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Details header" "File Explorer's column header over a list, as Files builds it."
    , example "Click a header to sort, drag a divider to resize, double-click it to fit, drag a header to reorder." $
        list
          [h 420, itemh 36, virtualItems (length rows) (detailsRow s rows)]
          [row [padding 16 0 12 0, fill False] [colheader [] (map (column' s) (colOrder s))]]
    ]
  where
    rows = sortedRows s

page :: PageDef
page = PageDef (State 0 False [0, 1, 2, 3] [260, 200, 160, 120]) update view
