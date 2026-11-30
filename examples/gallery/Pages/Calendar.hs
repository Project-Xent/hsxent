{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Calendar (page) where

import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import Xent.Attr (date, maxdate, mindate, mode)

data State = State Int Int

data Msg = Select Int Bool | Multi Bool

ymd :: Int -> Int -> Int -> Int
ymd y m d = y * 10000 + m * 100 + d

update :: Msg -> State -> State
update (Select d True) (State _ n) = State d n
update (Select d False) (State cur n) = State (if cur == d then 0 else cur) n
update (Multi on') (State cur n) = State cur (P.max 0 (n + if on' then 1 else -1))

dateText :: Int -> Text
dateText 0 = "Nothing selected"
dateText d = "Selected: " <> pad 4 (d `div` 10000) <> "-" <> pad 2 (d `div` 100 `mod` 100) <> "-" <> pad 2 (d `mod` 100)

view :: State -> El Msg
view (State cur count) =
  column
    [gap 20, items #stretch]
    [ pageHeader "CalendarView" "A month grid that scrolls through MinDate..MaxDate. The header button zooms out to the year and decade views, the arrows page by month, year or decade, and Ctrl+Up / Ctrl+Down switch views from the keyboard."
    , example "A CalendarView with single selection (the default)." $
        demo [calendar [date cur, mode #single, onDate (\(IndexBoolEvent d on') -> Select d on')]] (dateText cur)
    , example "SelectionMode Multiple: each click toggles a date." $
        demo [calendar [mode #multiple, onDate (\(IndexBoolEvent _ on') -> Multi on')]] (shown count <> " date" <> pluralS count <> " selected")
    , example "MinDate and MaxDate limit the range; the arrows disable at the ends." $
        plain [calendar [date (ymd 2026 4 15), mindate (ymd 2026 3 10), maxdate (ymd 2026 7 20)]]
    , example "A disabled CalendarView." $ plain [calendar [enabled False]]
    ]

page :: PageDef
page = PageDef (State 20261014 0) update view
