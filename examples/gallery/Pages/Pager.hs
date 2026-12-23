{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Pager (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (display, nitem)
import qualified Xent.Attr as XA

data State = State Int Int Int

data Msg = Select Int | Number Int | Combo Int

update :: Msg -> State -> State
update (Select i) (State _ b c) = State i b c
update (Number i) (State a _ c) = State a i c
update (Combo i) (State a b _) = State a b i

view :: State -> El Msg
view (State s n c) =
  column
    [gap 20, items #stretch]
    [ pageHeader "PagerControl" "A numeric/arrow pager (distinct from the dot PipsPager): First/Previous/Next/Last buttons around a number panel with ellipses, a NumberBox, or a ComboBox."
    , example "Number panel (32 pages) with First/Last buttons." $
        card
          [gap 12, items #start]
          [ pager [nitem 32, sel s, display #buttonPanel, XA.first #visible, XA.last #visible, onSelect Select]
          , text ("Page " <> shown (s + 1) <> " of 32") [fontsize 13]
          ]
    , example "NumberBox display." $ pager [nitem 32, sel n, display #numberBox, onSelect Number]
    , example "ComboBox display." $ pager [nitem 32, sel c, display #comboBox, onSelect Combo]
    ]

page :: PageDef
page = PageDef (State 0 0 0) update view
