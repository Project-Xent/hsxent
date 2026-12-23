{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Tooltip (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.A11y as A
import Xent.Attr (offsetx, offsety, placement, targetid)

newtype State = State Int

data Msg = Tip

update :: Msg -> State -> State
update Tip (State n) = State (n + 1)

view :: State -> El Msg
view (State events) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ToolTip" "Give any element a `tip`; it shows after a short hover."
    , example "A Button with a ToolTip." $
        cardOf
          [ row
              [gap 8, items #center, wrap #wrap]
              [ button "Hover me" [tip "A simple ToolTip on a Button"]
              , iconbutton [icon "Save", tip "Icon-only buttons especially need one", a11y [A.name "Save"]]
              ]
          ]
    , example "ToolTip with custom Placement, Offset, TargetID, and Opened/Closed events." $
        demo
          [ row
              [gap 12, items #center]
              [ popup
                  ( tooltip
                      [ text' "Below the pointer, or below [Anchor] on keyboard focus"
                      , placement #bottom
                      , offsetx 12
                      , offsety 6
                      , targetid "tip-anchor"
                      , onOpened Tip
                      , onClosed Tip
                      ]
                      []
                  )
                  (button "Hover (points to target)" [])
              , text "[Anchor]" [fontweight #semiBold, a11y [A.id "tip-anchor"]]
              ]
          ]
          ("Opened/Closed events: " <> shown events)
    ]

page :: PageDef
page = PageDef (State 0) update view
