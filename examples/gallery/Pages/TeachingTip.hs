{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TeachingTip (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (action, actionaccent, open, subtitle, untargeted)

data State = State Bool Int Int

data Msg = Toggle | Action | Close Int

update :: Msg -> State -> State
update Toggle (State o a r) = State (not o) a r
update Action (State o a r) = State o (a + 1) r
update (Close r) (State _ a _) = State False a r

view :: State -> El Msg
view (State isOpen actions reason) =
  column
    [gap 20, items #stretch]
    [ pageHeader "TeachingTip" "A lightweight teaching surface with subtitle, action, and close affordances."
    , example "Untargeted tip toggled from the model." $
        demo [button (if isOpen then "Hide tip" else "Show tip") [onInvoke Toggle]] (if isOpen then "Tip is open." else "Tip is closed.")
    , teachtip
        "Welcome to FluXent"
        [ open isOpen
        , subtitle "Explore the WinUI 3 control gallery."
        , icon "Lightbulb"
        , action "Got it"
        , actionaccent True
        , untargeted True
        , onInvoke Action
        , onClose Close
        ]
        []
    , example "Tip events." $
        cardOf [text ("Action clicks: " <> shown actions <> ". Last close reason: " <> shown reason <> ".") [fontsize 13]]
    ]

page :: PageDef
page = PageDef (State False 0 (-1)) update view
