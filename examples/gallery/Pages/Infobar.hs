{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Infobar (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (closable, message, severity)

newtype State = State [Bool]

data Msg = Close Int | Reset

titles :: [Text]
titles = ["Informational", "Success", "Warning", "Error"]

severities :: [InfoBarSeverity]
severities = [#informational, #success, #warning, #error]

update :: Msg -> State -> State
update (Close i) (State xs) = State [if n == i then False else x | (n, x) <- zip [0 ..] xs]
update Reset _ = State [True, True, True, True]

bar :: [Bool] -> Int -> Maybe (El Msg)
bar open' i
  | open' !! i =
      Just (infobar (titles !! i) [key i, message "Essential app message; closable like the real control.", severity (severities !! i), closable True, onClose (const (Close i))])
  | otherwise = Nothing

view :: State -> El Msg
view (State open') =
  column
    [gap 20, items #stretch]
    [ pageHeader "InfoBar" "Use an InfoBar for essential status messages. Closing one just flips a model flag."
    , example "One bar per severity; close them, then restore." $
        column
          [gap 8, items #stretch]
          [ column [gap 8, items #stretch] [b | Just b <- map (bar open') [0 .. 3]]
          , button "Restore all info bars" [alignself #start, onInvoke Reset]
          ]
    ]

page :: PageDef
page = PageDef (State [True, True, True, True]) update view
