{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Radio (page) where

import Common
import Pages.Def
import Xent.Attr (groupname)
import Xent.Prelude

data State = State {pickedIx :: Int, groupA :: Int, groupB :: Int}

data Msg = Pick Int Bool | PickA Int Bool | PickB Int Bool

options :: [Text]
options = ["Option 1", "Option 2", "Option 3"]

update :: Msg -> State -> State
update (Pick i True) s = s {pickedIx = i}
update (PickA i True) s = s {groupA = i}
update (PickB i True) s = s {groupB = i}
update _ s = s

grouped :: Text -> Int -> (Int -> Bool -> Msg) -> [El Msg]
grouped name current msg =
  [radio ("Group " <> name <> " - " <> shown (i + 1)) [groupname name, checked (current == i), onChange (msg i)] | i <- [0, 1]]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "RadioButton" "RadioButtons present a set of mutually exclusive options — the model holds the index."
    , example "A group of RadioButtons." $
        demo
          [column [gap 8] [radio o [checked (pickedIx s == i), onChange (Pick i)] | (i, o) <- zip [0 ..] options]]
          ("You selected " <> (options !! pickedIx s))
    , example "Two groups via GroupName in one panel." $
        demo
          [column [gap 8] (grouped "A" (groupA s) PickA ++ grouped "B" (groupB s) PickB)]
          ("A: " <> shown (groupA s) <> ", B: " <> shown (groupB s))
    ]

page :: PageDef
page = PageDef (State 0 0 0) update view
