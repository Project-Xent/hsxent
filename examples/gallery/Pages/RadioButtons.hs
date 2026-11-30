{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.RadioButtons (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Int

newtype Msg = Select Int

choices :: [Text]
choices = ["Option A", "Option B", "Option C"]

update :: Msg -> State -> State
update (Select i) _ = State i

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "RadioButtons" "A grouped set of mutually exclusive radio options — one control, one selection index."
    , example "A RadioButtons group with a header." $
        demo [radiogroupOf (Just "Background") choices [sel s, onSelect Select]] ("Selected: " <> status)
    ]
  where
    status = if s >= 0 && s < length choices then choices !! s else "Nothing selected"

page :: PageDef
page = PageDef (State 0) update view
