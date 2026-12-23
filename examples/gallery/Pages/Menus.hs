{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Menus (page) where

import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (accel, delay, groupname, interval, menukind, open, overlaymode, placement, url)

data State = State
  { choice :: Int
  , dropped :: Int
  , repeats :: Int
  , wordWrap :: Bool
  , zoom :: Int
  , flyoutOpen :: Bool
  , flyoutEvents :: Int
  }

data Msg = Menu Int | Drop Int | Wrap Bool | Zoom Int | Flyout Bool | FlyoutEvent | Repeat

choices :: [Text]
choices =
  [ "(nothing yet)", "Send email", "Open calendar", "Print", "File > New", "File > Open...", "File > Exit"
  , "Edit > Undo", "Edit > Redo", "Help > About"
  ]

update :: Msg -> State -> State
update (Menu i) s = s {choice = i}
update (Drop i) s = s {dropped = i}
update (Wrap v) s = s {wordWrap = v}
update (Zoom i) s = s {zoom = i}
update (Flyout v) s = s {flyoutOpen = v, flyoutEvents = flyoutEvents s + (if v then 1 else 0)}
update FlyoutEvent s = s {flyoutEvents = flyoutEvents s + 1}
update Repeat s = s {repeats = repeats s + 1}

item :: Int -> Text -> Text -> El Msg
item i icon' accel' =
  menuitem (if T.null rest then full else T.drop 3 rest) [icon icon', accel accel', onInvoke (Menu i)] []
  where
    full = choices !! i
    (_, rest) = T.breakOn " > " full

viewMenu :: State -> El Msg
viewMenu s =
  menufly
    [text' "View"]
    ( menuitem "Word Wrap" [accel "Alt+Z", menukind #toggle, checked (wordWrap s), onInvoke (Wrap (not (wordWrap s)))] []
        : menusep
        : [ menuitem (shown (100 + i * 25) <> "%") [menukind #radio, groupname "zoom", checked (zoom s == i), onInvoke (Zoom i)] []
          | i <- [0 .. 2]
          ]
    )

flyoutOf :: State -> El Msg
flyoutOf s =
  flyout
    [ open (flyoutOpen s)
    , placement #right
    , overlaymode #on
    , onOpening FlyoutEvent
    , onOpened (Flyout True)
    , onClosing FlyoutEvent
    , onClosed (Flyout False)
    ]
    [text "Arbitrary controls inside a Flyout." [fontsize 13], button "Dismiss" [onInvoke (Flyout False)]]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Menus & links" "MenuBar and DropDownButton open flyout menus; RepeatButton fires while held; HyperlinkButton opens a URL."
    , example "A MenuBar with File / Edit / Help menus." $
        card
          [gap 12, items #stretch]
          [ menubar
              []
              [ menufly [text' "File"] [item 4 "" "Ctrl+N", item 5 "" "Ctrl+O", menusep, item 6 "" ""]
              , menufly [text' "Edit"] [item 7 "Undo" "Ctrl+Z", item 8 "Redo" "Ctrl+Y"]
              , viewMenu s
              , menufly [text' "Help"] [item 9 "" ""]
              ]
          , text
              ( "Last choice: " <> (choices !! choice s) <> " | Wrap: " <> (if wordWrap s then "On" else "Off")
                  <> " | Zoom: " <> shown (100 + zoom s * 25) <> "%"
              )
              [fontsize 13]
          ]
    , example "A DropDownButton with a menu." $
        demo
          [dropdown "Actions" [] [item' 1 "Mail", item' 2 "Forward", menusep, item' 3 "Print"]]
          ("Last choice: " <> (choices !! dropped s))
    , example "A custom Flyout with LightDismissOverlayMode and lifecycle events." $
        demo
          [popup (flyoutOf s) (button "Open Flyout" [])]
          ("Flyout open: " <> (if flyoutOpen s then "yes" else "no") <> " | Events: " <> shown (flyoutEvents s))
    , example "A RepeatButton keeps firing while pressed." $
        demo
          [ row
              [gap 8, items #center]
              [repeat "Click and hold" [onInvoke Repeat], repeat "Slow repeat" [delay 800, interval 300, onInvoke Repeat]]
          ]
          ("Fired " <> shown (repeats s) <> " time" <> pluralS (repeats s))
    , example "A HyperlinkButton opens the project page." $
        cardOf [link "FluXent on GitHub" [url "https://github.com/Project-Xent"]]
    ]
  where
    item' i icon' = menuitem (choices !! i) [icon icon', onInvoke (Drop i)] []

page :: PageDef
page = PageDef (State 0 0 0 False 0 False 0) update view
