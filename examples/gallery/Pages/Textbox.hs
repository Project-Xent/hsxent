{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Textbox (page) where

import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude

data State = State Text Text

data Msg = Name Text | Password Text

update :: Msg -> State -> State
update (Name t) (State _ p) = State t p
update (Password t) (State n _) = State n t

view :: State -> El Msg
view (State name' password') =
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
    ]
  where
    chars = T.length password'

page :: PageDef
page = PageDef (State "" "") update view
