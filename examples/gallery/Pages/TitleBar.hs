{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TitleBar (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (showback, showtoggle, subtitle, titleslot)

data State = State Int Int Bool

data Msg = Back | Pane | Slots

update :: Msg -> State -> State
update Back (State b n s) = State (b + 1) n s
update Pane (State b n s) = State b (n + 1) s
update Slots (State b n s) = State b n (not s)

slotsDemo :: Bool -> El Msg
slotsDemo visible
  | not visible = titlebar "FluXent Gallery" [subtitle "Preview"] []
  | otherwise =
      titlebar
        "FluXent Gallery"
        [subtitle "Preview"]
        [ navslot [keyText "left-header", titleslot #leftHeader] [text "Left header" [fontsize 12]]
        , navslot [keyText "content", titleslot #content] [button "Remove slots" [onInvoke Slots]]
        , navslot [keyText "right-header", titleslot #rightHeader] [text "Right header" [fontsize 12]]
        ]

view :: State -> El Msg
view (State back pane slots) =
  column
    [gap 20, items #stretch]
    [ pageHeader "TitleBar" "A window title-bar band: an app icon, title and subtitle, plus optional back and pane-toggle buttons. Opt into window integration to make the band drag the window."
    , example "Icon, title, subtitle, back and pane-toggle buttons." $
        card
          [gap 0, items #stretch, padding 0 0 0 0]
          [titlebar "FluXent Gallery" [subtitle "Preview", icon "Home", showback True, showtoggle True, onInvoke Back, onToggle (const Pane)] []]
    , example "Content, left header, and right header" $
        column [gap 8, items #stretch] [button "Toggle title bar slots" [onInvoke Slots], slotsDemo slots]
    , example "Button events." $
        cardOf [text ("Back clicks: " <> shown back <> ".  Pane-toggle clicks: " <> shown pane <> ".") [fontsize 13]]
    ]

page :: PageDef
page = PageDef (State 0 0 False) update view
