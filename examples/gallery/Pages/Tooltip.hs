{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Tooltip (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.A11y as A

data State = State

data Msg

update :: Msg -> State -> State
update _ s = s

view :: State -> El Msg
view _ =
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
    ]

page :: PageDef
page = PageDef State update view
