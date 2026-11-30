{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.PullRefresh (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (refreshing, virtualItems)

data State = State Bool Int

data Msg = Refresh | Done

update :: Msg -> State -> State
update Refresh (State _ n) = State True (n + 1)
update Done (State _ n) = State False n

view :: State -> El Msg
view (State busy count) =
  column
    [gap 20, items #stretch]
    [ pageHeader "PullToRefresh" "A RefreshContainer wrapping scrollable content. Pull from the top edge to refresh."
    , example "List inside a top-edge pull container." $
        column
          [gap 12, items #stretch]
          [ refresh [h 360, refreshing busy, onRefresh (const Refresh)] [list [grow 1, itemh 40, virtualItems 40 (\i -> text ("Row " <> shown i) [])] []]
          , text ("Refresh count: " <> shown count <> ". " <> (if busy then "Refreshing…" else "Idle")) [fontsize 13]
          , button "End refresh" [onInvoke Done, enabled busy]
          ]
    ]

page :: PageDef
page = PageDef (State False 0) update view
