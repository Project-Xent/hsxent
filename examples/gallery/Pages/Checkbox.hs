{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Checkbox (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (indeterminate, threestate)

data State = State Bool Int Bool

data Msg = Two Bool | Three Int | Enabled Bool

checkedState, indeterminateState :: Int
checkedState = 1
indeterminateState = 2

update :: Msg -> State -> State
update (Two v) (State _ t e) = State v t e
update (Three v) (State b _ e) = State b v e
update (Enabled v) (State b t _) = State b t v

view :: State -> El Msg
view (State two three isEnabled) =
  column
    [gap 20, items #stretch]
    [ pageHeader "CheckBox" "CheckBox controls let the user select a combination of binary options."
    , example "A 2-state CheckBox." $
        demo [checkbox "Two-state CheckBox" [checked two, onChange Two]] (if two then "Checked" else "Unchecked")
    , example "A 3-state CheckBox: a click cycles unchecked, checked, indeterminate." $
        demo
          [ checkbox
              "Three-state CheckBox"
              [checked (three == checkedState), indeterminate (three == indeterminateState), threestate True, onState Three]
          ]
          threeText
    , example "CheckBoxes can be disabled." $
        cardOf
          [ checkbox "Enabled option" [checked isEnabled, onChange Enabled]
          , checkbox "Disabled option" [enabled False]
          , checkbox "Disabled and checked" [checked True, enabled False]
          ]
    ]
  where
    threeText
      | three == checkedState = "Checked"
      | three == indeterminateState = "Indeterminate"
      | otherwise = "Unchecked"

page :: PageDef
page = PageDef (State False indeterminateState False) update view
