{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.DragDrop (page) where

import qualified Data.Text as T
import Common
import Pages.Def
import System.Environment (getExecutablePath)
import System.IO.Unsafe (unsafePerformIO)
import Xent.Prelude
import qualified Xent.Attr as XA
import Xent.Attr (dragfiles, dragtext)

data State = State {hovering :: Bool, wasFiles :: Bool, dropped :: Text, hasDrop :: Bool, doneCode :: Int}

data Msg = Hover Bool | Files Text | Text Text | Done Int

update :: Msg -> State -> State
update (Hover v) s = s {hovering = v}
update (Files t) s = s {dropped = t, hasDrop = True, wasFiles = True}
update (Text t) s = s {dropped = t, hasDrop = True, wasFiles = False}
update (Done d) s = s {doneCode = d}

completed :: State -> Text
completed s
  | doneCode s >= 0 && doneCode s <= 3 = ["Last drag was cancelled.", "Last drag was copied.", "Last drag was moved.", "Last drag was linked."] !! doneCode s
  | otherwise = "Drag a card into Explorer, another app, or the target above."

source :: Text -> Text -> Text -> El Msg
source label' text'' files' = column [dragtext text'', dragfiles files', onDragcompleted Done] [cardOf [text label' [fontsize 14]]]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Drag and drop" "OLE drag and drop: drop targets, drag sources, and the system drag image."
    , example "A drop target that copies files or text." target
    , example "Drag sources. The file card offers this gallery's executable." $
        column
          [gap 12, items #start]
          [ row [gap 12] [source "Drag this text" "Hello from Xent" "", source "Drag this program file" "" exe]
          , text (completed s) [fontsize 14]
          ]
    ]
  where
    exe = T.pack (unsafePerformIO getExecutablePath)
    target =
      column
        [XA.drop #copy, onDraghover Hover, onDropfiles Files, onDroptext Text]
        [ card
            [gap 12, items #stretch]
            [ text (if hovering s then "Release to drop." else "Drag files from Explorer or text from another app onto this card.") [fontsize 14, fontweight #semiBold]
            , text (if wasFiles s then "Files:" else "Text:") [fontsize 12]
            , text (if hasDrop s then dropped s else "Nothing dropped yet.") [fontsize 14]
            ]
        ]

page :: PageDef
page = PageDef (State False False "" False (-1)) update view
