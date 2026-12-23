{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Button (page) where

import Common
import Pages.Def
import qualified Xent.A11y as A
import Xent.Attr (clickmode)
import Xent.Prelude

data State = State {clicks :: Int, disabled :: Bool, presses :: Int, hovers :: Int}

data Msg = Click | Press | Hover | Disable Bool

update :: Msg -> State -> State
update Click s = s {clicks = clicks s + 1}
update Press s = s {presses = presses s + 1}
update Hover s = s {hovers = hovers s + 1}
update (Disable v) s = s {disabled = v}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Button" "The Button control provides a Click event to respond to user input. It posts a message; nothing calls back into your code."
    , example "A simple Button with text content." $
        demo
          [button "Standard button" [onInvoke Click, enabled (not (disabled s))], checkbox "Disable button" [checked (disabled s), onChange Disable]]
          ("Clicked " <> shown (clicks s) <> " time" <> pluralS (clicks s))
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
    , example "ClickMode Press / Hover." $
        demo
          [button "Press mode" [clickmode #press, onInvoke Press], button "Hover mode" [clickmode #hover, onInvoke Hover]]
          ("Press: " <> shown (presses s) <> " | Hover: " <> shown (hovers s))
    ]

page :: PageDef
page = PageDef (State 0 False 0 0) update view
