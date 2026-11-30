{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Looping (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Int

newtype Msg = Select Int

months, speeds :: [Text]
months = ["January", "February", "March", "April", "May", "June", "July", "August", "September", "October", "November", "December"]
speeds = ["Slowest", "Slow", "Normal", "Fast", "Fastest"]

update :: Msg -> State -> State
update (Select i) _ = State i

view :: State -> El Msg
view (State s) =
  column
    [gap 20, items #stretch]
    [ pageHeader "LoopingSelector" "A LoopingSelector is the wheel the date and time pickers spin. It snaps to whole items, so whichever item comes to rest in the middle is the selection."
    , example "A looping wheel. Spinning past either end carries on from the other." $
        demo [looping [w 140, h 200, items months, sel s, wrap True, onSelect Select]] (months !! (s `mod` length months))
    , example "Without looping the wheel stops at the first and last item." $
        plain [looping [w 140, h 200, items speeds, sel 2]]
    , example "A disabled LoopingSelector." $
        plain [looping [w 140, h 200, items months, sel 0, wrap True, enabled False]]
    ]

page :: PageDef
page = PageDef (State 3) update view
