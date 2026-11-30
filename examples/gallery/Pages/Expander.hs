{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Expander (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (expanded)

data State = State Bool Bool

data Msg = Expand Bool | Check Bool

update :: Msg -> State -> State
update (Expand v) (State _ c) = State v c
update (Check v) (State e _) = State e v

view :: State -> El Msg
view (State isOpen isChecked) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Expander" "An Expander shows a header and reveals a content region when toggled."
    , example "An Expander with interactive content." $
        expander
          "This Expander is bound to the model"
          [expanded isOpen, onToggle Expand]
          [ text "Anything can live in here — it is a normal container." []
          , checkbox "Even this checkbox from the CheckBox page" [checked isChecked, onChange Check]
          ]
    ]

page :: PageDef
page = PageDef (State False False) update view
