{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Textbox (page, leave) where

import Data.Dynamic (Dynamic, fromDynamic, toDyn)
import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Attr (multiline, readonly, sellength, selstart)
import Xent.Prelude

data State = State
  { nameText :: Text
  , passwordText :: Text
  , notesText :: Text
  , selText :: Text
  , selStart :: Int
  , selLength :: Int
  , pastes :: Int
  , selPush :: Int
  }

data Msg = Name Text | Password Text | Notes Text | SelText Text | Selection Int Int | SelectFive | Paste

readonlyLog :: Text
readonlyLog =
  T.intercalate
    "\n"
    [ "Build log (read-only scrollable)"
    , "[1/4] Configure llvm-mingw C23 target"
    , "[2/4] Compile xent-core DirectWrite backend"
    , "[3/4] Verify WinUI TextBox top alignment"
    , "[4/4] Package 60fps composition assets"
    , "Done: 0 warnings, 0 errors."
    ]

update :: Msg -> State -> State
update (Name t) s = s {nameText = t}
update (Password t) s = s {passwordText = t}
update (Notes t) s = s {notesText = t}
update (SelText t) s = s {selText = t}
update (Selection from n) s = s {selStart = from, selLength = n}
update SelectFive s = s {selStart = 0, selLength = 5, selPush = selPush s + 1}
update Paste s = s {pastes = pastes s + 1}

leave :: Dynamic -> Dynamic
leave d = maybe d (\s -> toDyn s {selPush = 0}) (fromDynamic d)

selectionBox :: State -> El Msg
selectionBox s =
  textbox
    "Select or paste here"
    ( [ w 340
      , text' (selText s)
      , selstart (selStart s)
      , sellength (selLength s)
      , onChange SelText
      , onSelection (\(RangeEvent from n) -> Selection (truncate from) (truncate n))
      , onPaste (const Paste)
      ]
        ++ [focus (selPush s) | selPush s > 0]
    )

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "TextBox" "A TextBox posts its content on every edit; the model decides what to keep."
    , example "A simple TextBox." $
        demo
          [textbox "Enter your name" [w 300, text' name', onChange Name]]
          (if T.null name' then "Waiting for input…" else "Hello, " <> name' <> "!")
    , example "A PasswordBox hides what you type." $
        demo
          [password "Enter a password" [w 300, text' password', onChange Password]]
          (shown chars <> " character" <> pluralS chars)
    , example "A multiline TextBox." $
        demo
          [ textbox
              "Enter notes (Enter inserts a newline)"
              [w 380, h 120, text' notes', multiline True, onChange Notes]
          ]
          ( shown noteChars
              <> " character"
              <> pluralS noteChars
              <> ", "
              <> shown noteLines
              <> " line"
              <> pluralS noteLines
          )
    , example "A read-only multiline TextBox." $
        demo
          [textbox "" [w 380, h 96, text' readonlyLog, multiline True, readonly True]]
          "Scrollable read-only log"
    , example "Controlled selection and paste notification." $
        demo
          [column [gap 8, items #start] [selectionBox s, button "Select first 5" [onInvoke SelectFive]]]
          ("Selection: " <> shown (selStart s) <> ", " <> shown (selLength s) <> " | Pastes: " <> shown (pastes s))
    ]
  where
    name' = nameText s
    password' = passwordText s
    notes' = notesText s
    chars = T.length password'
    noteChars = T.length notes'
    noteLines = if T.null notes' then 0 else 1 + T.count "\n" notes'

page :: PageDef
page = PageDef (State "" "" "" "Hello Xent TextBox" 0 0 0 0) update view
