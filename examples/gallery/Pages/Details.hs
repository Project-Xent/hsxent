{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Details (page) where

import qualified Data.List as L
import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (contentw, maxw, menukind, minw, sort, textalign, trim, virtualItems, x, y)

data State = State
  { sortCol :: Int
  , descending :: Bool
  , colOrder :: [Int]
  , widths :: [Float]
  , scrollXPos :: Float
  , ctxAct :: Text
  , ctxName :: Text
  , hidden :: [Int]
  }

data Msg = Sort Int | Resize Int Float | Fit Int | Reorder Int Int | Scroll Float | Ctx Text Text | ToggleCol Int | FitAll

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

visible :: State -> [Int]
visible s = filter (`notElem` hidden s) (colOrder s)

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
  | to >= 0 && to < length (visible s) = s {colOrder = L.take at rest ++ [c] ++ L.drop at rest}
  | otherwise = s
  where
    rest = filter (/= c) (colOrder s)
    at = length (L.takeWhile (/= visible s !! to) (colOrder s))
update (Scroll sx) s = s {scrollXPos = sx}
update (Ctx act name) s = s {ctxAct = act, ctxName = name}
update (ToggleCol c) s = s {hidden = if c `elem` hidden s then filter (/= c) (hidden s) else c : hidden s}
update FitAll s = s {widths = [if c `elem` hidden s then old else fitWidth c | (c, old) <- zip [0 ..] (widths s)]}

sortedRows :: State -> [[Text]]
sortedRows s = map fst (applyOrder (L.sortOn key dataRows))
  where
    key (cells, size) = if sortCol s == 3 then (size, "") else (0, cells !! sortCol s)
    applyOrder = if descending s then reverse else id

align :: Int -> TextAlign
align c = if c == 3 then #right else #left

columnMenu :: State -> [El Msg]
columnMenu s =
  [menuitem (headers !! c) [menukind #toggle, checked (c `notElem` hidden s), onInvoke (ToggleCol c)] [] | c <- [1 .. 3]]
    ++ [menusep, menuitem "Size all columns to fit" [icon "AutoEnhanceOn", onInvoke FitAll] []]

toolbar :: State -> El Msg
toolbar s =
  row
    [gap 12, items #center, wrap #wrap]
    ( [checkbox (headers !! c) [checked (c `notElem` hidden s), onChange (const (ToggleCol c))] | c <- [1 .. 3]]
        ++ [button "Size all to fit" [onInvoke FitAll]]
    )

column' :: State -> Int -> El Msg
column' s c =
  colitem
    (headers !! c)
    [ w (widths s !! c)
    , minw 80
    , maxw 480
    , textalign (align c)
    , sort (if sortCol s /= c then #none else if descending s then #descending else #ascending)
    , onInvoke (Sort c)
    , onResize (Resize c)
    , onFit (Fit c)
    , onReorder (Reorder c)
    ]

detailsRow :: State -> [[Text]] -> Int -> El Msg
detailsRow s rows index =
  contextMenu
    [ menuitem "Open item" [icon "OpenInNewWindow", onInvoke (Ctx "Open" rowName)] []
    , menuitem "Copy name" [icon "Copy", onInvoke (Ctx "Copy" rowName)] []
    , menusep
    , menuitem "Properties" [icon "Info", onInvoke (Ctx "Properties" rowName)] []
    ]
    $ row
      [items #center]
      [ text ((rows !! index) !! c) [w (widths s !! c - 2 * cellPad), mx cellPad, textalign (align c), fontsize (if c > 0 then 12 else 14), textwrap False, trim #char]
      | c <- visible s
      ]
  where
    rowName = head (rows !! index)

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Details header" "File Explorer's column header over a virtualized list, horizontally synced."
    , example "Click to sort, drag/double-click/keyboard splitter to resize, drag or Alt+Left/Right to reorder." $
        contextMenu
          [ menuitem "Reset sort" [icon "Sort", onInvoke (Sort 0)] []
          , menuitem "Size all to fit" [icon "AutoEnhanceOn", onInvoke FitAll] []
          ]
          $ column
            [gap 8, items #stretch]
            [ toolbar s
            , column
                [items #stretch]
                [ contextMenu (columnMenu s) $
                    colheader [ml 16, mr 12, x (scrollXPos s), onScroll (Scroll . scrollX)] (map (column' s) (visible s))
                , list
                    [ h 380
                    , itemh 36
                    , contentw (sum [widths s !! c | c <- visible s] + 28)
                    , x (scrollXPos s)
                    , y (0 / 0)
                    , onScroll (Scroll . scrollX)
                    , virtualItems (length rows) (detailsRow s rows)
                    ]
                    []
                ]
            , text status [fontsize 12]
            ]
    ]
  where
    rows = sortedRows s
    sxText = shown (round (scrollXPos s) :: Int)
    status =
      if T.null (ctxAct s)
        then "Scroll X: " <> sxText <> " px | Right-click header to toggle columns, Tab to splitter or Alt+Left/Right to reorder"
        else "Scroll X: " <> sxText <> " px | Context menu: " <> ctxAct s <> " \"" <> ctxName s <> "\""

page :: PageDef
page = PageDef (State 0 False [0, 1, 2, 3] [340, 280, 240, 200] 0 "" "" []) update view
