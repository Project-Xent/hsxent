{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ItemsView (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (invoked, itemw, mode, virtualItems)

newtype State = State Int

newtype Msg = Invoke Int

update :: Msg -> State -> State
update (Invoke i) _ = State i

itemsCell :: Int -> El msg
itemsCell i =
  card [p 12, items #center] [text ("Item " <> shown i) [fontweight #semiBold], text "Tap to invoke" [fontsize 11]]

view :: State -> El Msg
view (State invoked') =
  column
    [gap 20, items #stretch]
    [ pageHeader "ItemsView" "ItemsRepeater + layout + ItemContainer chrome. Here: a wrapping flow of 24 cards."
    , example "Flow layout with ItemInvoked (no selection chrome)." $
        column
          [gap 12, items #stretch]
          [ itemsview [h 360, itemh 96, itemw 140, gap 8, mode #none, invoked True, onInvoke Invoke, virtualItems 24 itemsCell] []
          , text (if invoked' >= 0 then "Invoked: " <> shown invoked' else "Tap a cell to invoke.") [fontsize 13]
          ]
    ]

page :: PageDef
page = PageDef (State (-1)) update view
