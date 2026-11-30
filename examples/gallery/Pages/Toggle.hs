{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Toggle (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Bool

newtype Msg = Light Bool

update :: Msg -> State -> State
update (Light v) _ = State v

view :: State -> El Msg
view (State isOn) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ToggleSwitch" "Use a ToggleSwitch for binary on/off settings that take effect immediately."
    , example "A simple ToggleSwitch." $
        demo
          [row [gap 12, items #center] [toggleswitch [checked isOn, onChange Light], text (if isOn then "On" else "Off") []]]
          (if isOn then "The lights are on." else "The lights are off.")
    ]

page :: PageDef
page = PageDef (State False) update view
