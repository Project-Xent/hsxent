{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Commandbar (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (accel, dynamic, labels, mode, open, secondary)

data State = State {lastIx :: Int, isOpen :: Bool, favOn :: Bool, boldOn :: Bool, stage :: Text, stages :: Int, overflow :: Int, overflows :: Int, share :: Int, filterText :: Text}

data Msg = Action Int | Open Bool | Fav Bool | Bold Bool | Stage Text | Overflow Int | Share Int | Filter Text

shareTargets :: [(Text, Text)]
shareTargets = [("Email", "Mail"), ("Copy link", "Link"), ("Nearby share", "Share")]

commands :: [Text]
commands = ["Add", "Edit", "Share", "Save", "Delete", "Copy", "Cut", "Paste", "Settings", "Print"]

update :: Msg -> State -> State
update (Action i) s = s {lastIx = i}
update (Open v) s = s {isOpen = v}
update (Fav v) s = s {favOn = v}
update (Bold v) s = s {boldOn = v}
update (Stage name) s = s {stage = name, stages = stages s + 1}
update (Overflow a) s = s {overflow = a, overflows = overflows s + 1}
update (Share i) s = s {share = i}
update (Filter t) s = s {filterText = t}

command :: Int -> Bool -> Text -> El Msg
command i secondary' accel'
  | accel' == "" = appbarbutton name [icon name, secondary secondary', onInvoke (Action i)]
  | otherwise = appbarbutton name [icon name, accel accel', secondary secondary', onInvoke (Action i)]
  where
    name = commands !! i

shareButton :: El Msg
shareButton =
  popup
    (menufly [] [menuitem name [icon glyph, onInvoke (Share i)] [] | (i, (name, glyph)) <- zip [0 ..] shareTargets])
    (appbarbutton "Share" [icon "Share", onInvoke (Action 2)])

barStatus :: State -> Text
barStatus s =
  "Cmd: " <> at commands (lastIx s) <> " | Share flyout: " <> at (map fst shareTargets) (share s)
    <> " | Filter: " <> (if filterText s == "" then "empty" else filterText s)
    <> " | Stage: " <> stage s <> " (" <> shown (stages s) <> ")"
  where
    at xs i = if i >= 0 then xs !! i else "none"

barCard :: El Msg -> Text -> El Msg
barCard bar status = card [gap 12, items #stretch] [text status [fontsize 13], bar]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "CommandBar" "A toolbar for primary commands, with secondary commands in an overflow menu."
    , example "Custom left Content, AppBarElementContainer (TextBox), AppBarButton Menu (Share), Opening/Closing." $ barCard labeled status
    , example "Labels on the right with dynamic overflow and DynamicOverflowItemsChanging." $ barCard dynamic' overflowStatus
    , example "Minimal closed display mode." $ barCard minimal status
    ]
  where
    status = barStatus s
    overflowStatus = "DynamicOverflowItemsChanging: " <> overflowName <> " (" <> shown (overflows s) <> ")"
    overflowName
      | overflow s == fromEnum DynamicOverflowActionAdding = "AddingToOverflow"
      | overflow s == fromEnum DynamicOverflowActionRemoving = "RemovingFromOverflow"
      | otherwise = "none"
    labeled =
      commandbar
        [ open (isOpen s)
        , onOpen Open
        , onOpening (Stage "Opening")
        , onOpened (Stage "Opened")
        , onClosing (Stage "Closing")
        , onClosed (Stage "Closed")
        ]
        [ text "Now editing: roadmap.docx" [fontsize 13, fontweight #semiBold, ml 8, mr 12]
        , appbarelement [padding 4 8 4 0] [textbox "Quick filter..." [w 136, text' (filterText s), onChange Filter]]
        , command 0 False "", command 1 False "", shareButton
        , appbarsep []
        , appbartoggle "Favorite" [icon "Favorite", checked (favOn s), onChange Fav]
        , command 8 True "Ctrl+I", command 9 True "Ctrl+P"
        ]
    dynamic' =
      commandbar
        [labels #right, dynamic True, onOverflowchanging Overflow]
        [ text "Toolbar" [fontsize 13, ml 8, mr 12]
        , command 0 False "", command 1 False "", command 2 False "", command 3 False ""
        , appbarsep []
        , command 4 False "", command 5 False "", command 6 False "", command 7 False ""
        , appbartoggle "Bold" [icon "Font", checked (boldOn s), secondary True, onChange Bold]
        , command 8 True "Ctrl+I"
        ]
    minimal = commandbar [mode #minimal] [command 0 False "", command 1 False "", command 9 True "Ctrl+P"]

page :: PageDef
page = PageDef (State (-1) False False False "Closed" 0 (-1) 0 (-1) "") update view
