{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.SplitView (page) where

import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (compactlen, display, open, header, offcontent, oncontent, openlen, overlaymode, placement, step, virtualItems)

data State = State
  { isOpen :: Bool
  , modeIx :: Int
  , onRight :: Bool
  , openLen :: Float
  , compactLen :: Float
  , navIx :: Int
  , scrim :: Bool
  , paneEvents :: Int
  }

data Msg = Toggle | Open Bool | Mode Int | Place Bool | OpenLen Float | CompactLen Float | Nav Int | Scrim Bool | PaneEvent

modes :: [Text]
modes = ["Inline", "CompactInline", "Overlay", "CompactOverlay"]

navLabels :: [Text]
navLabels = ["People", "Globe", "Message", "Mail"]

update :: Msg -> State -> State
update Toggle s = s {isOpen = not (isOpen s)}
update (Open v) s = s {isOpen = v}
update (Mode m) s = s {modeIx = m}
update (Place r) s = s {onRight = r}
update (OpenLen v) s = s {openLen = v}
update (CompactLen v) s = s {compactLen = v}
update (Nav i) s = s {navIx = i}
update (Scrim v) s = s {scrim = v}
update PaneEvent s = s {paneEvents = paneEvents s + 1}

navRow :: Bool -> Int -> El msg
navRow right i
  | right = row [gap 24, items #center, padding 0 0 2 0] [text label [grow 1], icon]
  | otherwise = row [gap 24, items #center, padding 2 0 0 0] [icon, text label []]
  where
    label = navLabels !! i
    icon = fonticon label []

pane :: State -> El Msg
pane s =
  column
    [gap 12, fill True, items #stretch, padding 0 12 0 0]
    [ text "PANE CONTENT" [fontsize 14, fontweight #semiBold, ml 60]
    , list [grow 1, itemh 40, sel (navIx s), onSelect Nav, virtualItems (length navLabels) (navRow (onRight s))] []
    ]

content :: State -> El Msg
content s =
  column
    [gap 12, padding 12 12 0 0]
    [ text "SPLITVIEW CONTENT" [fontsize 14, fontweight #semiBold]
    , text (if navIx s >= 0 then navLabels !! navIx s <> " Page" else "") [fontsize 14]
    ]

option :: Text -> El Msg -> El Msg
option header' control = column [gap 4] [text header' [fontsize 14], control]

options :: State -> El Msg
options s =
  column
    [gap 12, items #start]
    [ button "IsPaneOpen" [style (if isOpen s then #accent else #standard), onInvoke Toggle]
    , toggleswitch [checked (onRight s), header "Placement", oncontent "Right", offcontent "Left", onChange Place]
    , option "DisplayMode" (combo "" [w 196, items modes, sel (modeIx s), onSelect Mode])
    , option "OpenPaneLength" (slider [w 196, XA.min 128, XA.max 500, value (openLen s), step 8, onChange OpenLen])
    , option "CompactPaneLength" (slider [w 196, XA.min 24, XA.max 128, value (compactLen s), step 8, onChange CompactLen])
    , checkbox "LightDismissOverlayMode: On" [checked (scrim s), onChange Scrim]
    , text ("Pane events: " <> shown (paneEvents s)) [fontsize 13]
    ]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "SplitView" "A collapsible side pane beside main content: Inline and CompactInline push the content; Overlay and CompactOverlay float the pane over it."
    , example "A basic SplitView." $
        row
          [gap 24, wrap #wrap]
          [ splitview
              [ w 400
              , h 300
              , open (isOpen s)
              , onOpen Open
              , display (toEnum (modeIx s) :: SplitViewDisplayMode)
              , placement (if onRight s then #right else #left)
              , openlen (openLen s)
              , compactlen (compactLen s)
              , overlaymode (if scrim s then #on else #auto)
              , onOpening PaneEvent
              , onOpened PaneEvent
              , onClosing PaneEvent
              , onClosed PaneEvent
              ]
              [splitbody [] [content s], splitpane [] [pane s]]
          , options s
          ]
    ]

page :: PageDef
page = PageDef (State True 0 False 256 48 (-1) False 0) update view
