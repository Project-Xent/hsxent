{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ScrollBar (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (dir, largechange, smallchange, viewport)

data State = State Double Double

data Msg = V Double | H Double

update :: Msg -> State -> State
update (V x) (State _ b) = State x b
update (H x) (State a _) = State a x

view :: State -> El Msg
view (State v hz) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ScrollBar" "A ScrollBar reports where the user asked to scroll to; it moves nothing on its own. ViewportSize is in the same units as the range and decides how much of the track the thumb covers."
    , example "A vertical ScrollBar over a range of 1000 with a viewport of 200." $
        demo [scrollbar [h 200, XA.max 1000, value v, viewport 200, onChange V]] (fixed 0 v)
    , example "A horizontal ScrollBar. Page steps come from LargeChange, the line buttons from SmallChange." $
        demo
          [scrollbar [w 300, dir #row, XA.max 500, value hz, viewport 100, smallchange 5, largechange 100, onChange H]]
          (fixed 0 hz)
    , example "A disabled ScrollBar." $ plain [scrollbar [h 200, XA.max 1000, value 300, viewport 200, enabled False]]
    ]

page :: PageDef
page = PageDef (State 200 0) update view
