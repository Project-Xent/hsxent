{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Split (page) where

import Common
import Pages.Def
import Xent.Prelude

data Action = None | Save | SaveAs | SaveAll

newtype State = State Action

data Msg = Primary | Menu Action

update :: Msg -> State -> State
update Primary _ = State Save
update (Menu a) _ = State a

view :: State -> El Msg
view (State action) =
  column
    [gap 20, items #stretch]
    [ pageHeader "SplitButton" "The left zone fires the default action; the chevron opens a menu of alternatives."
    , example "A SplitButton for saving with alternatives." $
        demo
          [ split
              "Save"
              [icon "Save", onInvoke Primary]
              [menuitem "Save as..." [onInvoke (Menu SaveAs)] [], menuitem "Save all" [onInvoke (Menu SaveAll)] []]
          ]
          ("Last action: " <> label')
    ]
  where
    label' = case action of
      None -> "(nothing yet)"
      Save -> "Saved"
      SaveAs -> "Saved as..."
      SaveAll -> "Saved all"

page :: PageDef
page = PageDef (State None) update view
