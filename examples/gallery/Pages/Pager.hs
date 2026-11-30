{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Pager (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (display, nitem)
import qualified Xent.Attr as XA

newtype State = State Int

newtype Msg = Select Int

update :: Msg -> State -> State
update (Select i) _ = State i

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "PagerControl" "A numeric/arrow pager (distinct from the dot PipsPager): First/Previous/Next/Last buttons around a number panel with ellipses, a NumberBox, or a ComboBox."
    , example "Number panel (32 pages) with First/Last buttons." $
        card
          [gap 12, items #start]
          [ pager [nitem 32, sel s, display #buttonPanel, XA.first #visible, XA.last #visible, onSelect Select]
          , text ("Page " <> shown (s + 1) <> " of 32") [fontsize 13]
          ]
    , example "NumberBox display." $ pager [nitem 32, sel s, display #numberBox, onSelect Select]
    , example "ComboBox display." $ pager [nitem 32, sel s, display #comboBox, onSelect Select]
    ]

page :: PageDef
page = PageDef (State 0) update view
