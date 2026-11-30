{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Commandbar (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (accel, dynamic, labels, mode, open, secondary)

data State = State {lastIx :: Int, isOpen :: Bool, favOn :: Bool, boldOn :: Bool}

data Msg = Action Int | Open Bool | Fav Bool | Bold Bool

commands :: [Text]
commands = ["Add", "Edit", "Share", "Save", "Delete", "Copy", "Cut", "Paste", "Settings", "Print"]

update :: Msg -> State -> State
update (Action i) s = s {lastIx = i}
update (Open v) s = s {isOpen = v}
update (Fav v) s = s {favOn = v}
update (Bold v) s = s {boldOn = v}

command :: Int -> Bool -> Text -> El Msg
command i secondary' accel'
  | accel' == "" = appbarbutton name [icon name, secondary secondary', onInvoke (Action i)]
  | otherwise = appbarbutton name [icon name, accel accel', secondary secondary', onInvoke (Action i)]
  where
    name = commands !! i

barCard :: El Msg -> Text -> El Msg
barCard bar status = card [gap 12, items #stretch] [text status [fontsize 14], bar]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "CommandBar" "A toolbar for primary commands, with secondary commands in an overflow menu."
    , example "Labels show when the bar is open; secondary commands go to the overflow menu." $ barCard labeled status
    , example "Labels on the right with dynamic overflow. Narrow the window to move commands into the menu." $ barCard dynamic' status
    , example "Minimal closed display mode." $ barCard minimal status
    ]
  where
    status = if lastIx s >= 0 then "You clicked: " <> (commands !! lastIx s) else "Click a command."
    labeled =
      commandbar
        [open (isOpen s), onOpen Open]
        [ command 0 False "", command 1 False "", command 2 False ""
        , appbarsep []
        , appbartoggle "Favorite" [icon "Favorite", checked (favOn s), onChange Fav]
        , command 8 True "Ctrl+I", command 9 True "Ctrl+P"
        ]
    dynamic' =
      commandbar
        [labels #right, dynamic True]
        [ command 0 False "", command 1 False "", command 2 False "", command 3 False ""
        , appbarsep []
        , command 4 False "", command 5 False "", command 6 False "", command 7 False ""
        , appbartoggle "Bold" [icon "Font", checked (boldOn s), secondary True, onChange Bold]
        , command 8 True "Ctrl+I"
        ]
    minimal = commandbar [mode #minimal] [command 0 False "", command 1 False "", command 9 True "Ctrl+P"]

page :: PageDef
page = PageDef (State (-1) False False False) update view
