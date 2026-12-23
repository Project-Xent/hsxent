{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Home (view) where

import Common
import Xent.Prelude
import Xent.Attr (message, severity)
import qualified Xent.A11y as A

tile :: Text -> Text -> Text -> El msg
tile icon' title body =
  card
    [grow 1]
    [ iconbutton [style #subtle, icon icon', enabled False, a11y [A.name title]]
    , text title [fontsize 16, fontweight #semiBold]
    , text body [fontsize 13]
    ]

view :: El msg
view =
  column
    [gap 20, items #stretch]
    [ pageHeader "FluXent Gallery" "WinUI 3-style controls driven from Haskell — every page is a view function over one model."
    , infobar "Welcome" [message "Pick a control in the navigation pane; everything you see is reconciled per frame.", severity #success] []
    , row
        [gap 12, items #stretch, fill True]
        [ tile "Send" "Elm loop" "Controls post messages; update evolves the model; view rebuilds."
        , tile "Sync" "Keyed diff" "The reconciler diffs the element tree and patches retained controls."
        , tile "Edit" "Typed attributes" "Attribute lists are checked against each control's class at compile time."
        ]
    ]
