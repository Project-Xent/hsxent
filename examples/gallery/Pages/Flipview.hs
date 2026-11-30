{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Flipview (page) where

import Common
import Pages.Def
import qualified Xent.Attr as XA
import Xent.Prelude
import Xent.Attr (nitem)

newtype State = State Int

newtype Msg = Select Int

titles :: [Text]
titles = ["Sunrise", "Forest", "Ocean", "Dunes", "Aurora"]

update :: Msg -> State -> State
update (Select i) _ = State i

flipPage :: Int -> El msg
flipPage i =
  card
    [items #center, justify #center]
    [text (titles !! i) [fontsize 32, fontweight #semiBold], text ("Page " <> shown (i + 1) <> " of 5") [fontsize 13]]

view :: State -> El Msg
view (State current) =
  column
    [gap 20, items #stretch]
    [ pageHeader "FlipView" "One page at a time: hover for the nav arrows, use the wheel or arrow keys, or drive it from the PipsPager below — both post the same message."
    , example "FlipView + PipsPager sharing one selected index." $
        column
          [gap 12, items #center]
          [ flip [w 560, h 300, sel current, onSelect Select] (map flipPage [0 .. 4])
          , pips [nitem 5, sel current, XA.nav #onHover, onSelect Select]
          ]
    ]

page :: PageDef
page = PageDef (State 0) update view
