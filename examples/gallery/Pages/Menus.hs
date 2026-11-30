{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Menus (page) where

import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (url)

data State = State Int Int

data Msg = Menu Int | Repeat

choices :: [Text]
choices =
  [ "(nothing yet)", "Send email", "Open calendar", "Print", "File > New", "File > Open...", "File > Exit"
  , "Edit > Undo", "Edit > Redo", "Help > About"
  ]

update :: Msg -> State -> State
update (Menu i) (State _ r) = State i r
update Repeat (State c r) = State c (r + 1)

item :: Int -> Text -> El Msg
item i icon' =
  menuitem (if T.null rest then full else T.drop 3 rest) [icon icon', onInvoke (Menu i)] []
  where
    full = choices !! i
    (_, rest) = T.breakOn " > " full

view :: State -> El Msg
view (State choice repeats) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Menus & links" "MenuBar and DropDownButton open flyout menus; RepeatButton fires while held; HyperlinkButton opens a URL."
    , example "A MenuBar with File / Edit / Help menus." $
        cardOf
          [ menubar
              []
              [ menufly [text' "File"] [item 4 "", item 5 "", menusep, item 6 ""]
              , menufly [text' "Edit"] [item 7 "Undo", item 8 "Redo"]
              , menufly [text' "Help"] [item 9 ""]
              ]
          ]
    , example "A DropDownButton with a menu." $
        demo
          [dropdown "Actions" [] [item' 1 "Mail", item' 2 "Forward", menusep, item' 3 "Print"]]
          ("Last choice: " <> (choices !! choice))
    , example "A RepeatButton keeps firing while pressed." $
        demo [repeat "Click and hold" [onInvoke Repeat]] ("Fired " <> shown repeats <> " time" <> pluralS repeats)
    , example "A HyperlinkButton opens the project page." $
        cardOf [link "FluXent on GitHub" [url "https://github.com/Project-Xent"]]
    ]
  where
    item' i icon' = menuitem (choices !! i) [icon icon', onInvoke (Menu i)] []

page :: PageDef
page = PageDef (State 0 0) update view
