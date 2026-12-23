{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.DatePicker (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (calendarid, date, dayvisible, header, maxyear, minyear, monthformat, yearformat)

newtype State = State Int

data Msg = Pick Int | Clear

update :: Msg -> State -> State
update (Pick d) _ = State d
update Clear _ = State 0

dateText :: Int -> Text
dateText 0 = "(no date)"
dateText d = "Picked: " <> pad 4 (d `div` 10000) <> "-" <> pad 2 (d `div` 100 `mod` 100) <> "-" <> pad 2 (d `mod` 100)

view :: State -> El Msg
view (State cur) =
  column
    [gap 20, items #stretch]
    [ pageHeader "DatePicker" "A button that shows the date in the system locale's order. It opens a flyout of looping selectors, and the date is only committed when the check button (or Enter) accepts it."
    , example "A DatePicker with nullable SelectedDate. Clear resets it to empty placeholders." $
        demo
          [row [gap 12, items #end] [datepicker [header "Pick a date", date cur, onValue Pick], button "Clear date" [onInvoke Clear]]]
          (dateText cur)
    , example "Column visibility, custom format templates, and CalendarIdentifier." $
        plain
          [ row
              [gap 16, wrap #wrap]
              [ datepicker
                  [ header "Card expiry (Month / Year)"
                  , date 20280901
                  , dayvisible False
                  , monthformat "{month.abbreviated}"
                  , yearformat "{year.full}"
                  ]
              , datepicker [header "JapaneseCalendar", date 20260501, calendarid "JapaneseCalendar"]
              ]
          ]
    , example "With no date each column shows its name." $ plain [datepicker [header "Birthday"]]
    , example "Years are limited to a range with MinYear and MaxYear." $
        plain [datepicker [header "2024 to 2030", date 20270615, minyear 2024, maxyear 2030]]
    , example "A disabled DatePicker." $ plain [datepicker [header "Disabled", date 20261012, enabled False]]
    ]

page :: PageDef
page = PageDef (State 20261012) update view
