{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Radio (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Int

data Msg = Pick Int Bool

options :: [Text]
options = ["Option 1", "Option 2", "Option 3"]

update :: Msg -> State -> State
update (Pick i True) _ = State i
update (Pick _ False) s = s

view :: State -> El Msg
view (State picked') =
  column
    [gap 20, items #stretch]
    [ pageHeader "RadioButton" "RadioButtons present a set of mutually exclusive options — the model holds the index."
    , example "A group of RadioButtons." $
        demo
          [column [gap 8] [radio o [checked (picked' == i), onChange (Pick i)] | (i, o) <- zip [0 ..] options]]
          ("You selected " <> (options !! picked'))
    ]

page :: PageDef
page = PageDef (State 0) update view
