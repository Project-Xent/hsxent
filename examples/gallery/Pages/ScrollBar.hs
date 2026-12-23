{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ScrollBar (page) where

import Common
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import qualified Xent.A11y as A
import Xent.Attr (dir, hbar, largechange, smallchange, vanchor, vbar, viewport, vmode)

data State = State Double Double Int

data Msg = V Double | H Double | Scrolled

update :: Msg -> State -> State
update (V x) (State _ b n) = State x b n
update (H x) (State a _ n) = State a x n
update Scrolled (State a b n) = State a b (n + 1)

wideContent :: Text -> El msg
wideContent label' = card [w 600, h 400, p 12] [text label' []]

view :: State -> El Msg
view (State v hz done) =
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
    , example "ScrollViewer: visible horizontal bar, hidden vertical bar with VerticalAnchorRatio=1 (left) vs VerticalScrollMode=Disabled (right)." $
        demo
          [ row
              [gap 16]
              [ scroll
                  [ w 260
                  , h 160
                  , a11y [A.id "scroll-sv-main", A.name "ScrollViewer Anchor"]
                  , hbar #visible
                  , vbar #hidden
                  , vanchor 1
                  , onScrollend (const Scrolled)
                  ]
                  [wideContent "H Visible / V Hidden / VAnchor=1.0"]
              , scroll
                  [w 260, h 160, a11y [A.id "scroll-sv-locked", A.name "ScrollViewer VLocked"], vmode #disabled]
                  [wideContent "VScrollMode=Disabled"]
              ]
          ]
          ("Scroll completed: " <> shown done)
    ]

page :: PageDef
page = PageDef (State 200 0 0) update view
