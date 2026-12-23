{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Expander (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (direction, expanded)

data State = State {isOpen :: Bool, isChecked :: Bool, openUp :: Bool, expandings :: Int, collapses :: Int}

data Msg = Expand Bool | Check Bool | ExpandUp Bool | Expanding | Collapsed

update :: Msg -> State -> State
update (Expand v) s = s {isOpen = v}
update (Check v) s = s {isChecked = v}
update (ExpandUp v) s = s {openUp = v}
update Expanding s = s {expandings = expandings s + 1}
update Collapsed s = s {collapses = collapses s + 1}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Expander" "An Expander shows a header and reveals a content region when toggled."
    , example "An Expander with interactive content." $
        expander
          "This Expander is bound to the model"
          [expanded (isOpen s), onToggle Expand]
          [ text "Anything can live in here — it is a normal container." []
          , checkbox "A checkbox inside the Expander" [checked (isChecked s), onChange Check]
          ]
    , example "ExpandDirectionUp with separate Expanding / Collapsed events." $
        demo
          [ expander
              "Expands upward above the header"
              [expanded (openUp s), direction #up, onToggle ExpandUp, onExpanding Expanding, onCollapsed Collapsed]
              [text "Upward content panel above the header." []]
          ]
          ("Expanding: " <> shown (expandings s) <> " | Collapsed: " <> shown (collapses s))
    ]

page :: PageDef
page = PageDef (State False False False 0 0) update view
