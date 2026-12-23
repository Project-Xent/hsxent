{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Toggle (page) where

import Common
import Pages.Def
import Xent.Attr (header, offcontent, oncontent)
import Xent.Prelude

data State = State Bool Bool

data Msg = Light Bool | Work Bool

update :: Msg -> State -> State
update (Light v) (State _ b) = State v b
update (Work v) (State a _) = State a v

view :: State -> El Msg
view (State isOn working) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ToggleSwitch" "Use a ToggleSwitch for binary on/off settings that take effect immediately."
    , example "A simple ToggleSwitch." $
        demo
          [toggleswitch [checked isOn, onChange Light]]
          (if isOn then "The lights are on." else "The lights are off.")
    , example "A ToggleSwitch with custom Header, OnContent, and OffContent." $
        demo
          [toggleswitch [checked working, header "Toggle work", oncontent "Working", offcontent "Do work", onChange Work]]
          (if working then "Working" else "Do work")
    ]

page :: PageDef
page = PageDef (State False False) update view
