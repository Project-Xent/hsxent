{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TimePicker (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (clock, header, step, time)

data State = State Int Int

data Msg = Pick12 Int | Pick24 Int | Clear

update :: Msg -> State -> State
update (Pick12 t) (State _ b) = State t b
update (Pick24 t) (State a _) = State a t
update Clear (State _ b) = State (-1) b

timeText :: Int -> Text
timeText m
  | m < 0 = "(no time)"
  | otherwise = "Picked: " <> pad 2 (m `div` 60) <> ":" <> pad 2 (m `mod` 60)

view :: State -> El Msg
view (State t12 t24) =
  column
    [gap 20, items #stretch]
    [ pageHeader "TimePicker" "Like the DatePicker, a button over a flyout of looping selectors. The clock follows Windows.Globalization DateTimeFormatter unless 12 or 24 hours is specified, and SelectedTime is nullable."
    , example "A 12-hour TimePicker with nullable SelectedTime." $
        demo
          [row [gap 12, items #end] [timepicker [header "Alarm", time t12, clock #h12, onValue Pick12], button "Clear time" [onInvoke Clear]]]
          (timeText t12)
    , example "A 24-hour clock with a 15 minute increment." $
        demo [timepicker [header "Departure", time t24, clock #h24, step 15, onValue Pick24]] (timeText t24)
    , example "With no time each column shows its name." $ plain [timepicker [header "Reminder"]]
    , example "A disabled TimePicker." $ plain [timepicker [header "Disabled", time (8 * 60), enabled False]]
    ]

page :: PageDef
page = PageDef (State (14 * 60 + 30) (9 * 60)) update view
