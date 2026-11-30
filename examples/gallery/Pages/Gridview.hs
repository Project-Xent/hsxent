{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Gridview (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (groups, itemw, virtualItems)

newtype State = State Int

newtype Msg = Select Int

gridGroups :: [Int]
gridGroups = [7, 12, 3, 18, 5, 9, 14, 2, 11, 6]

update :: Msg -> State -> State
update (Select i) _ = State i

gridCell :: Int -> El msg
gridCell i =
  column
    [items #center, justify #center]
    [text (shown i) [fontsize 20, fontweight #semiBold], text ("Item " <> shown i) [fontsize 11]]

gridHeader :: Int -> El msg
gridHeader g = text ("Group " <> shown (g + 1)) []

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "GridView" "The same virtualized items host wrapping cells across auto-fit columns. Arrow keys navigate in 2D; the selection ring is the WinUI accent border."
    , example "10,000 uniform cells; columns follow the width." $
        column
          [gap 12, items #stretch]
          [ gridview [h 420, itemh 104, itemw 152, sel s, onSelect Select, virtualItems 10000 gridCell] []
          , text (if s >= 0 then "Selected cell: " <> shown s else "Nothing selected yet.") [fontsize 13]
          ]
    , example "Grouped: each group starts a new row under its header; headers stick while the group is in view." $
        gridview [h 420, itemh 104, itemw 152, sel (-1), groups gridGroups gridHeader, virtualItems 0 gridCell] []
    ]

page :: PageDef
page = PageDef (State (-1)) update view
