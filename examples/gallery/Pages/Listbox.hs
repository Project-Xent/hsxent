{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Listbox (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (virtualItems)

newtype State = State Int

newtype Msg = Select Int

fonts :: [Text]
fonts = ["Arial", "Calibri", "Cambria", "Consolas", "Courier New", "Georgia", "Segoe UI", "Tahoma", "Times New Roman", "Verdana"]

update :: Msg -> State -> State
update (Select i) _ = State i

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ListBox" "The bordered list surface with accent-filled selection."
    , example "Selection fills the row with the accent at WinUI's 0.6/0.8/0.9 opacities." $
        row
          [gap 16, wrap #wrap]
          [ listbox [w 260, h 320, itemh 40, sel s, onSelect Select, virtualItems (length fonts) (\i -> text (fonts !! i) [])] []
          , text (if s >= 0 then "Font: " <> (fonts !! s) else "Pick a font.") [fontsize 13]
          ]
    ]

page :: PageDef
page = PageDef (State (-1)) update view
