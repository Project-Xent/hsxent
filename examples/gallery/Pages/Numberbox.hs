{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Numberbox (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (description, expression, header, largestep, placeholder, spin, step)

newtype State = State Double

newtype Msg = Quantity Double

update :: Msg -> State -> State
update (Quantity v) _ = State v

view :: State -> El Msg
view (State q) =
  column
    [gap 20, items #stretch]
    [ pageHeader "NumberBox" "Use a NumberBox for numeric input with spin buttons, wheel, and keyboard support."
    , example "A NumberBox that evaluates expressions." $
        plain [number [header "Enter an expression:", value (0 / 0), placeholder "1 + 2^2", expression True]]
    , example "A NumberBox with spin buttons (0–100)." $
        demo [number [header "Enter an integer:", spin #inline, XA.min 0, XA.max 100, step 1, value q, onChange Quantity]] ("Quantity: " <> fixed 0 q)
    , example "A NumberBox with compact spin buttons." $
        plain
          [ number
              [ header "Enter an integer:"
              , description "The spin buttons appear while the box has focus."
              , value (0 / 0)
              , step 1
              , largestep 10
              , spin #compact
              ]
          ]
    ]

page :: PageDef
page = PageDef (State 1) update view
