{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.SplitView (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (display, open, placement)

data State = State Bool Int Bool

data Msg = Toggle | Open Bool | Mode Int | Place Bool

modes :: [Text]
modes = ["Inline", "CompactInline", "Overlay", "CompactOverlay"]

update :: Msg -> State -> State
update Toggle (State o m r) = State (not o) m r
update (Open v) (State _ m r) = State v m r
update (Mode m) (State o _ r) = State o m r
update (Place r) (State o m _) = State o m r

paneItem :: Text -> Text -> El msg
paneItem icon' label' =
  row
    [h 40, items #center]
    [row [w 48, items #center, justify #center] [fonticon icon' [fontsize 16]], text label' []]

view :: State -> El Msg
view (State isOpen mode' onRight) =
  column
    [gap 20, items #stretch]
    [ pageHeader "SplitView" "A collapsible side pane beside main content: Inline and CompactInline push the content; Overlay and CompactOverlay float the pane over it."
    , row
        [gap 12, items #center, wrap #wrap]
        [combo "Display mode" [items modes, sel mode', onSelect Mode], checkbox "Pane on right" [checked onRight, onChange Place]]
    , splitview
        [h 320, open isOpen, onOpen Open, display (toEnum mode' :: SplitViewDisplayMode), placement (if onRight then #right else #left)]
        [splitbody [] [content], splitpane [] [pane]]
    ]
  where
    pane =
      column
        [gap 4, items #stretch, py 8]
        [paneItem "Home" "Home", paneItem "Folder" "Documents", paneItem "Camera" "Pictures", paneItem "Settings" "Settings"]
    content =
      column
        [gap 12, items #start, p 16]
        [ button "☰ Toggle pane" [onInvoke Toggle]
        , text "Main content area" [fontsize 20, fontweight #semiBold]
        , text (if isOpen then "The pane is open." else "The pane is collapsed.") [fontsize 13]
        ]

page :: PageDef
page = PageDef (State False 0 False) update view
