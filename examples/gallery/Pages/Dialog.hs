{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Dialog (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (closable, close, default_button, full_size, open, primary, primary_enabled, secondary)

data State = State {isOpen :: Bool, result :: Int, primaryOn :: Bool, fullSize :: Bool, locked :: Bool, closings :: Int}

data Msg = OpenIt | Result Int | PrimaryOn Bool | FullSize Bool | Lock Bool | Closing

results :: [Text]
results = ["Cancelled", "Deleted", "Archived"]

update :: Msg -> State -> State
update OpenIt s = s {isOpen = True}
update (Result r) s = s {isOpen = False, result = r}
update (PrimaryOn v) s = s {primaryOn = v}
update (FullSize v) s = s {fullSize = v}
update (Lock v) s = s {locked = v}
update Closing s = s {closings = closings s + 1}

lockBox :: State -> El Msg
lockBox s = checkbox "Cancel Closing event" [checked (locked s), onChange Lock]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "ContentDialog" "A modal dialog controlled by the model: open while a flag is true."
    , example "A dialog with Delete / Cancel buttons, enabled toggles, FullSizeDesired, and cancellable Closing." $
        demo
          [ column
              [gap 8]
              [ button "Show dialog" [onInvoke OpenIt]
              , checkbox "IsPrimaryButtonEnabled" [checked (primaryOn s), onChange PrimaryOn]
              , checkbox "FullSizeDesired" [checked (fullSize s), onChange FullSize]
              , lockBox s
              ]
          ]
          ("Last result: " <> (if result s >= 0 && result s <= 2 then results !! result s else "(none yet)") <> " | Closing events: " <> shown (closings s))
    , dialog
        "Delete file?"
        [ open (isOpen s)
        , primary "Delete"
        , secondary "Archive"
        , close "Cancel"
        , default_button #close
        , primary_enabled (primaryOn s)
        , full_size (fullSize s)
        , closable (not (locked s))
        , onClosing Closing
        , onClose Result
        ]
        [text "This file will be permanently removed. This cannot be undone." [fontsize 14], lockBox s]
    ]

page :: PageDef
page = PageDef (State False (-1) True False False 0) update view
