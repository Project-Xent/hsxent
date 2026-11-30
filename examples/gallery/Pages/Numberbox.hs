{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Numberbox (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (step)

newtype State = State Double

newtype Msg = Quantity Double

update :: Msg -> State -> State
update (Quantity v) _ = State v

view :: State -> El Msg
view (State q) =
  column
    [gap 20, items #stretch]
    [ pageHeader "NumberBox" "Use a NumberBox for numeric input with spin buttons, wheel, and keyboard support."
    , example "A NumberBox with spin buttons (0–100)." $
        demo [number [XA.min 0, XA.max 100, step 1, value q, onChange Quantity]] ("Quantity: " <> fixed 0 q)
    ]

page :: PageDef
page = PageDef (State 1) update view
