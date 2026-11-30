{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.SelectorBar (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Int

newtype Msg = Select Int

entriesList :: [(Maybe Text, Text, Bool)]
entriesList = [(Just "List", "All", False), (Just "MusicNote", "Music", False), (Just "Video", "Video", False), (Just "Pictures", "Photos", False)]

update :: Msg -> State -> State
update (Select i) _ = State i

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "SelectorBar" "A horizontal strip of pill toggles — one selected item at a time."
    , example "Icon+text selector items." $
        demo [selector [items entriesList, sel s, onSelect Select] []] status
    ]
  where
    status = if s >= 0 && s < length entriesList then (case entriesList !! s of (_, t, _) -> "Filter: " <> t) else "No filter selected."

page :: PageDef
page = PageDef (State 0) update view
