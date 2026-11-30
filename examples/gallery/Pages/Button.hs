{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Button (page) where

import Common
import Pages.Def
import qualified Xent.A11y as A
import Xent.Prelude

data State = State Int Bool

data Msg = Click | Disable Bool

update :: Msg -> State -> State
update Click (State n d) = State (n + 1) d
update (Disable v) (State n _) = State n v

view :: State -> El Msg
view (State clicks disabled) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Button" "The Button control provides a Click event to respond to user input. It posts a message; nothing calls back into your code."
    , example "A simple Button with text content." $
        demo
          [button "Standard button" [onInvoke Click, enabled (not disabled)], checkbox "Disable button" [checked disabled, onChange Disable]]
          ("Clicked " <> shown clicks <> " time" <> pluralS clicks)
    , example "Built-in styles applied to Button." $
        cardOf
          [ row
              [gap 8, items #center, wrap #wrap]
              [ button "Accent style button" [style #accent]
              , button "Standard style button" []
              , button "Subtle style button" [style #subtle]
              , button "Text style button" [style #text]
              ]
          ]
    , example "A Button with graphical content." $
        cardOf
          [ row
              [gap 8, items #center, wrap #wrap]
              [button "Save" [icon "Save"], button "Share" [icon "Share"], iconbutton [icon "Mail", a11y [A.name "Mail"]]]
          ]
    ]

page :: PageDef
page = PageDef (State 0 False) update view
