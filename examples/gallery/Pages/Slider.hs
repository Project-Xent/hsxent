{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Slider (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (dir, header, largechange, range, rangeend, rangestart, reversed, smallchange, snapsto, step, thumbtip, tick, tickplace)

data State = State
  { basic :: Float
  , step' :: Float
  , tick' :: Float
  , vert :: Float
  , lo :: Float
  , hi :: Float
  , reversed' :: Float
  , drags :: Int
  , dragging :: Bool
  }

data Msg = Basic Float | Step Float | Tick Float | Vert Float | Range Float Float | Reversed Float | DragStart | DragEnd

update :: Msg -> State -> State
update (Basic v) s = s {basic = v}
update (Step v) s = s {step' = v}
update (Tick v) s = s {tick' = v}
update (Vert v) s = s {vert = v}
update (Range a b) s = s {lo = a, hi = b}
update (Reversed v) s = s {reversed' = v}
update DragStart s = s {dragging = True}
update DragEnd s = s {dragging = False, drags = drags s + 1}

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
          [slider [w 300, range True, rangestart (lo s), rangeend (hi s), tick 10, tickplace #outside, onRange (\(RangeEvent a b) -> Range a b), onThumbstart (const DragStart), onThumbend (const DragEnd)]]
          (fixed 0 (lo s) <> " - " <> fixed 0 (hi s) <> " | drags: " <> shown (drags s) <> (if dragging s then " (dragging)" else ""))
    , example "A reversed Slider with a Header and no thumb tooltip." $
        demo
          [slider [w 300, value (reversed' s), reversed True, thumbtip False, header "Volume", onChange Reversed]]
          (fixed 0 (reversed' s))
    ]

page :: PageDef
page = PageDef (State 50 800 40 40 30 70 30 0 False) update view
