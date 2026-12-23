{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Infobar (page) where

import Common
import Pages.Def
import qualified Xent.Attr as XA
import Xent.Prelude
import Xent.Attr (action, closable, iconvisible, message, open, severity)

data State = State {bars :: [Bool], syncClosed :: Bool, iconOn :: Bool, actions :: Int}

data Msg = Close Int | Reset | SyncToggle | IconOn Bool | Action

titles :: [Text]
titles = ["Informational", "Success", "Warning", "Error"]

severities :: [InfoBarSeverity]
severities = [#informational, #success, #warning, #error]

update :: Msg -> State -> State
update (Close i) s = s {bars = [n /= i && x | (n, x) <- zip [0 ..] (bars s)]}
update Reset s = s {bars = [True, True, True, True]}
update SyncToggle s = s {syncClosed = not (syncClosed s)}
update (IconOn v) s = s {iconOn = v}
update Action s = s {actions = actions s + 1}

bar :: [Bool] -> Int -> Maybe (El Msg)
bar open' i
  | open' !! i =
      Just (infobar (titles !! i) [key i, message "Essential app message; closable like the real control.", severity (severities !! i), closable True, onClose (const (Close i))] [])
  | otherwise = Nothing

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "InfoBar" "Use an InfoBar for essential status messages. Closing one just flips a model flag."
    , example "One bar per severity; close them, then restore." $
        column
          [gap 8, items #stretch]
          [ column [gap 8, items #stretch] [b | Just b <- map (bar (bars s)) [0 .. 3]]
          , button "Restore all info bars" [alignself #start, onInvoke Reset]
          ]
    , example "Controlled Closed, ActionText, custom Icon, HideIcon, and custom Content." $
        column
          [gap 8, items #stretch]
          [ row
              [gap 12, items #center]
              [ button (if syncClosed s then "Open InfoBar" else "Close InfoBar") [onInvoke SyncToggle]
              , checkbox "IsIconVisible" [checked (iconOn s), onChange IconOn]
              , text ("Action clicks: " <> shown (actions s)) [fontsize 13]
              ]
          , infobar
              "Syncing"
              [ message "Background workspace sync in progress."
              , severity #informational
              , closable True
              , open (not (syncClosed s))
              , iconvisible (iconOn s)
              , icon "Sync"
              , action "Retry"
              , onInvoke Action
              , onClose (const SyncToggle)
              ]
              [progress [value 65, XA.max 100]]
          ]
    ]

page :: PageDef
page = PageDef (State [True, True, True, True] False True 0) update view
