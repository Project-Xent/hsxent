{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Dialog (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (close, contenth, default_button, open, primary)

data State = State Bool Int

data Msg = OpenIt | Result Int

results :: [Text]
results = ["Cancelled", "Deleted", "Secondary"]

update :: Msg -> State -> State
update OpenIt (State _ r) = State True r
update (Result r) _ = State False r

view :: State -> El Msg
view (State isOpen result) =
  column
    [gap 20, items #stretch]
    [ pageHeader "ContentDialog" "A modal dialog controlled by the model: open while a flag is true."
    , example "A dialog with Delete / Cancel buttons. Cancel is the default." $
        demo [button "Show dialog" [onInvoke OpenIt]] ("Last result: " <> (if result >= 0 && result <= 2 then results !! result else "(none yet)"))
    , dialog
        "Delete file?"
        [open isOpen, primary "Delete", close "Cancel", default_button #close, w 400, contenth 56, onClose Result]
        [text "This file will be permanently removed. This cannot be undone." [fontsize 14]]
    ]

page :: PageDef
page = PageDef (State False (-1)) update view
