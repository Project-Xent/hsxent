{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Flipview (page) where

import Common
import Pages.Def
import qualified Xent.Attr as XA
import Xent.Prelude
import Xent.Attr (nextvis, nitem, prevvis)

data State = State Int Int Int

data Msg = Select Int | Wrap Int | Endless Int

titles :: [Text]
titles = ["Sunrise", "Forest", "Ocean", "Dunes", "Aurora"]

update :: Msg -> State -> State
update (Select i) (State _ b c) = State i b c
update (Wrap i) (State a _ c) = State a i c
update (Endless i) (State a b _) = State a b i

flipPage :: Int -> El msg
flipPage i =
  card
    [items #center, justify #center]
    [text (titles !! i) [fontsize 32, fontweight #semiBold], text ("Page " <> shown (i + 1) <> " of 5") [fontsize 13]]

view :: State -> El Msg
view (State current wrapped endless) =
  column
    [gap 20, items #stretch]
    [ pageHeader "FlipView" "One page at a time: hover for the nav arrows, use the wheel or arrow keys, or drive it from the PipsPager below — both post the same message."
    , example "FlipView + PipsPager sharing one selected index." $
        column
          [gap 12, items #center]
          [ flip [w 560, h 300, sel current, onSelect Select] (map flipPage [0 .. 4])
          , pips [nitem 5, sel current, XA.nav #onHover, onSelect Select]
          ]
    , example "PipsPager with Wrap, PreviousButton=Visible, NextButton=OnHover." $
        demo
          [pips [nitem 5, sel wrapped, wrap #wrap, prevvis #visible, nextvis #onHover, onSelect Wrap]]
          ("Page " <> shown (wrapped + 1) <> " of 5")
    , example "PipsPager without a known page count: a negative count keeps adding pages." $
        demo
          [pips [nitem (-1), sel endless, prevvis #visible, nextvis #visible, onSelect Endless]]
          ("Page " <> shown (endless + 1))
    ]

page :: PageDef
page = PageDef (State 0 0 0) update view
