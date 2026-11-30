{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Slider (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (dir, largechange, range, rangeend, rangestart, smallchange, snapsto, step, tick, tickplace)

data State = State {basic :: Float, step' :: Float, tick' :: Float, vert :: Float, lo :: Float, hi :: Float}

data Msg = Basic Float | Step Float | Tick Float | Vert Float | Range Float Float

update :: Msg -> State -> State
update (Basic v) s = s {basic = v}
update (Step v) s = s {step' = v}
update (Tick v) s = s {tick' = v}
update (Vert v) s = s {vert = v}
update (Range a b) s = s {lo = a, hi = b}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Slider" "Use a Slider when users should be able to set a value along a continuous or stepped range."
    , example "A simple Slider." $ demo [slider [w 300, value (basic s), onChange Basic]] (fixed 0 (basic s))
    , example "A Slider with range and steps specified." $
        demo
          [slider [w 300, XA.min 500, XA.max 1000, value (step' s), step 10, smallchange 10, largechange 100, onChange Step]]
          (fixed 0 (step' s))
    , example "A Slider with tick marks." $
        demo [slider [w 300, value (tick' s), tick 20, tickplace #outside, snapsto #ticks, onChange Tick]] (fixed 0 (tick' s))
    , example "A vertical Slider: arrow keys move it, the minimum sits at the bottom." $
        demo [slider [h 180, value (vert s), dir #column, tick 20, tickplace #outside, onChange Vert]] (fixed 0 (vert s))
    , example "A range Slider: two thumbs that cannot cross, each reachable with Tab." $
        demo
          [slider [w 300, range True, rangestart (lo s), rangeend (hi s), tick 10, tickplace #outside, onRange (\(RangeEvent a b) -> Range a b)]]
          (fixed 0 (lo s) <> " - " <> fixed 0 (hi s))
    ]

page :: PageDef
page = PageDef (State 50 800 40 40 30 70) update view
