{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Combo (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (editable)

data State = State {color' :: Int, font :: Int, edit :: Int, submitted :: Text}

data Msg = Color Int | Font Int | Edit Int | Submit Text

colors, fonts :: [Text]
colors = ["Blue", "Green", "Red", "Yellow"]
fonts =
  [ "Arial", "Bahnschrift", "Cambria", "Candara", "Comic Sans MS", "Consolas", "Constantia", "Corbel"
  , "Courier New", "Ebrima", "Gabriola", "Gadugi", "Georgia", "Impact", "Lucida Console", "MS Gothic"
  , "MV Boli", "Marlett", "Segoe Print", "Segoe Script", "Segoe UI", "SimSun", "Sylfaen", "Symbol"
  , "Tahoma", "Times New Roman", "Trebuchet MS", "Verdana"
  ]

update :: Msg -> State -> State
update (Color i) s = s {color' = i}
update (Font i) s = s {font = i}
update (Edit i) s = s {edit = i}
update (Submit t) s = s {submitted = t}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "ComboBox" "Use a ComboBox to let the user pick one item from a drop-down list."
    , example "A ComboBox with items defined inline." $
        demo [combo "Pick a color" [items colors, sel (color' s), onSelect Color]] (picked colors (color' s))
    , example "A ComboBox with a long scrolling list." $
        demo [combo "Pick a font" [items fonts, sel (font s), onSelect Font]] (picked fonts (font s))
    , example "An editable ComboBox: type to highlight a match, press Enter to submit any text." $
        demo [combo "Type or pick a color" [items colors, sel (edit s), editable True, onSelect Edit, onSubmit Submit]] editOut
    ]
  where
    editOut
      | edit s >= 0 = picked colors (edit s)
      | not (null' (submitted s)) = "Submitted: " <> submitted s
      | otherwise = "Nothing submitted yet"
    null' t = t == ""

page :: PageDef
page = PageDef (State (-1) (-1) (-1) "") update view
