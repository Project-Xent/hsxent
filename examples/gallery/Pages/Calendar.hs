{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Calendar (page) where

import Common
import Data.Word (Word32)
import Pages.Def
import Xent.Attr (blackoutdates, date, dayofweekformat, densities, display, grouplabel, maxdate, mindate, mode, selecteddates, weeks)
import Xent.Prelude

data State = State
  { current :: Int
  , multi :: [Int]
  , displayMode :: CalendarDisplayMode
  , loaded :: (Int, Int)
  , loadedOff :: [Int]
  }

data Msg = Select Int Bool | Multi Int Bool | Preset | Clear | Display Int | Range Int Int

modes :: [(CalendarDisplayMode, Text)]
modes = [(#month, "Month"), (#year, "Year"), (#decade, "Decade")]

densityBars :: [(Int, [Word32])]
densityBars = [(20260415, [0x3B82F6FF, 0x10B981FF, 0xF59E0BFF]), (20260420, [0xEF4444FF, 0x8B5CF6FF])]

ymd :: Int -> Int -> Int -> Int
ymd y m d = y * 10000 + m * 100 + d

blackoutFor :: Int -> Int -> [Int]
blackoutFor from to = [ymd (m `div` 12) (m `mod` 12 + 1) day | m <- [month from .. month to], day <- [5, 15, 25]]
  where
    month d = d `div` 10000 * 12 + d `div` 100 `mod` 100 - 1

update :: Msg -> State -> State
update (Select d True) s = s {current = d}
update (Select d False) s = if current s == d then s {current = 0} else s
update (Multi d on') s = s {multi = filter (/= d) (multi s) ++ [d | on']}
update Preset s = s {multi = [20260410, 20260415, 20260422]}
update Clear s = s {multi = []}
update (Display m) s = s {displayMode = toEnum m}
update (Range from to) s = s {loaded = (from, to), loadedOff = blackoutFor from to}

dateText :: Int -> Text
dateText 0 = "Nothing selected"
dateText d = "Selected: " <> pad 4 (d `div` 10000) <> "-" <> pad 2 (d `div` 100 `mod` 100) <> "-" <> pad 2 (d `mod` 100)

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "CalendarView" "A month grid that scrolls through MinDate..MaxDate. The header button zooms out to the year and decade views, the arrows page by month, year or decade, and Ctrl+Up / Ctrl+Down switch views from the keyboard."
    , example "A CalendarView with single selection (the default)." $
        demo [calendar [date (current s), mode #single, onDate (picks Select)]] (dateText (current s))
    , example "SelectionMode Multiple with controlled SelectedDates." $
        demo
          [ column
              [gap 12]
              [ row [gap 8] [button "Select 3 dates" [onInvoke Preset], button "Clear dates" [onInvoke Clear]]
              , calendar [mode #multiple, selecteddates (multi s), onDate (picks Multi)]
              ]
          ]
          (shown count <> " date" <> pluralS count <> " selected")
    , example "Controlled DisplayMode, 4 weeks in view, group labels, blackout dates, and density bars." $
        demo
          [ column
              [gap 12]
              [ row [gap 8] [button name [onInvoke (Display (fromEnum m))] | (m, name) <- modes]
              , calendar
                  [ date (ymd 2026 4 15)
                  , mindate (ymd 2026 3 10)
                  , maxdate (ymd 2026 7 20)
                  , weeks 4
                  , grouplabel True
                  , dayofweekformat "{dayofweek.abbreviated}"
                  , display (displayMode s)
                  , blackoutdates [20260412, 20260418]
                  , densities densityBars
                  , onDisplaychanged Display
                  ]
              ]
          ]
          ("DisplayMode: " <> maybe "" id (lookup (displayMode s) modes))
    , example "The visible range is announced before it shows; the 5th, 15th and 25th are blacked out for that range only." $
        demo
          [calendar [date (ymd 2026 4 10), blackoutdates (loadedOff s), onVisiblerange (\(DateRange from to) -> Range from to)]]
          ("Loaded: " <> pad 8 (fst (loaded s)) <> " to " <> pad 8 (snd (loaded s)))
    , example "A disabled CalendarView." $ plain [calendar [enabled False]]
    ]
  where
    count = length (multi s)
    picks msg (IndexBoolEvent d on') = msg d on'

page :: PageDef
page = PageDef (State 20261014 [] #month (0, 0) []) update view
