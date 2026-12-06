{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Textbox (page) where

import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Attr (multiline, readonly)
import Xent.Prelude

data State = State Text Text Text

data Msg = Name Text | Password Text | Notes Text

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
update (Name t) (State _ p m) = State t p m
update (Password t) (State n _ m) = State n t m
update (Notes t) (State n p _) = State n p t

view :: State -> El Msg
view (State name' password' notes') =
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
    ]
  where
    chars = T.length password'
    noteChars = T.length notes'
    noteLines = if T.null notes' then 0 else 1 + T.count "\n" notes'

page :: PageDef
page = PageDef (State "" "" "") update view
