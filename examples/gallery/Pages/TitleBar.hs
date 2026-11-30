{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TitleBar (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (showback, showtoggle, subtitle, titleslot)

data State = State Int Int

data Msg = Back | Pane

update :: Msg -> State -> State
update Back (State b p) = State (b + 1) p
update Pane (State b p) = State b (p + 1)

slotsDemo :: Bool -> El Msg
slotsDemo visible
  | not visible = titlebar "FluXent Gallery" [subtitle "Preview"] []
  | otherwise =
      titlebar
        "FluXent Gallery"
        [subtitle "Preview"]
        [ navslot [keyText "left-header", titleslot #leftHeader] [text "Left header" [fontsize 12]]
        , navslot [keyText "content", titleslot #content] [button "Remove slots" [onInvoke Pane]]
        , navslot [keyText "right-header", titleslot #rightHeader] [text "Right header" [fontsize 12]]
        ]

view :: State -> El Msg
view (State back pane) =
  column
    [gap 20, items #stretch]
    [ pageHeader "TitleBar" "A window title-bar band: an app icon, title and subtitle, plus optional back and pane-toggle buttons. Opt into window integration to make the band drag the window."
    , example "Icon, title, subtitle, back and pane-toggle buttons." $
        card
          [gap 0, items #stretch, padding 0 0 0 0]
          [titlebar "FluXent Gallery" [subtitle "Preview", icon "Home", showback True, showtoggle True, onInvoke Back, onToggle (const Pane)] []]
    , example "Content, left header, and right header" $
        column [gap 8, items #stretch] [button "Toggle title bar slots" [onInvoke Pane], slotsDemo (odd pane)]
    , example "Button events." $
        cardOf [text ("Back clicks: " <> shown back <> ".  Pane-toggle clicks: " <> shown pane <> ".") [fontsize 13]]
    ]

page :: PageDef
page = PageDef (State 0 0) update view
