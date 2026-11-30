{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Progress (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (indeterminate, state)

data State = State Float Bool

data Msg = Value Float | Indeterminate Bool

update :: Msg -> State -> State
update (Value v) (State _ i) = State v i
update (Indeterminate i) (State v _) = State v i

view :: State -> El Msg
view (State v indet) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Progress" "ProgressBar and ProgressRing show determinate progress or indeterminate activity."
    , example "Bar and ring bound to the same slider." $
        card
          [gap 16, items #stretch]
          [ row
              [gap 16, items #center, justify #spaceBetween, fill True, wrap #wrap]
              [slider [w 300, value v, onChange Value], text (fixed 0 v <> "%") [], checkbox "Indeterminate" [checked indet, onChange Indeterminate]]
          , progress [value v, indeterminate indet]
          , progressring [value v, indeterminate indet]
          ]
    , example "ProgressBar can be paused or show an error, determinate or not." $
        card
          [gap 16, items #stretch]
          [ progress [w 400, value v]
          , progress [w 400, value v, state #paused]
          , progress [w 400, value v, state #error]
          , progress [w 400, indeterminate True, state #paused]
          , progress [w 400, indeterminate True, state #error]
          ]
    ]

page :: PageDef
page = PageDef (State 60 False) update view
