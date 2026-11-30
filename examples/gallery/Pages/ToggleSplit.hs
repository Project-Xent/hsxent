{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ToggleSplit (page) where

import Common
import Pages.Def
import Xent.Prelude

data Align = Primary | AlignLeft | AlignCenter | AlignRight

data State = State Bool Align

data Msg = Toggle Bool | Click | Menu Align

update :: Msg -> State -> State
update (Toggle v) (State _ a) = State v a
update Click (State c _) = State c Primary
update (Menu a) (State c _) = State c a

view :: State -> El Msg
view (State isOn lastPick) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ToggleSplitButton" "The left zone toggles checked state; the chevron opens a menu of secondary actions."
    , example "Toggle + menu split button." $
        demo
          [ togglesplit
              "Bold"
              [icon "Bold", checked isOn, onChange Toggle, onInvoke Click]
              [ menuitem "Align left" [onInvoke (Menu AlignLeft)] []
              , menuitem "Align center" [onInvoke (Menu AlignCenter)] []
              , menuitem "Align right" [onInvoke (Menu AlignRight)] []
              ]
          ]
          ((if isOn then "On" else "Off") <> " — " <> describe lastPick)
    ]
  where
    describe Primary = "(primary click)"
    describe AlignLeft = "Align left"
    describe AlignCenter = "Align center"
    describe AlignRight = "Align right"

page :: PageDef
page = PageDef (State False Primary) update view
