{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.DatePicker (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (date, header, maxyear, minyear)

newtype State = State Int

newtype Msg = Pick Int

update :: Msg -> State -> State
update (Pick d) _ = State d

dateText :: Int -> Text
dateText 0 = "(no date)"
dateText d = "Picked: " <> pad 4 (d `div` 10000) <> "-" <> pad 2 (d `div` 100 `mod` 100) <> "-" <> pad 2 (d `mod` 100)

view :: State -> El Msg
view (State cur) =
  column
    [gap 20, items #stretch]
    [ pageHeader "DatePicker" "A button that shows the date in the system locale's order. It opens a flyout of looping selectors, and the date is only committed when the check button (or Enter) accepts it."
    , example "A DatePicker with a header. Escape or a click outside dismisses it unchanged." $
        demo [datepicker [header "Pick a date", date cur, onValue Pick]] (dateText cur)
    , example "With no date each column shows its name." $ plain [datepicker [header "Birthday"]]
    , example "Years are limited to a range with MinYear and MaxYear." $
        plain [datepicker [header "2024 to 2030", date 20270615, minyear 2024, maxyear 2030]]
    , example "A disabled DatePicker." $ plain [datepicker [header "Disabled", date cur, enabled False]]
    ]

page :: PageDef
page = PageDef (State 20261012) update view
