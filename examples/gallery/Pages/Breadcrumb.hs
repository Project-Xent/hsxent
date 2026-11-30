{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Breadcrumb (page) where

import Common
import Pages.Def
import Xent.Prelude

newtype State = State Int

newtype Msg = Click Int

crumbs, folders :: [Text]
crumbs = ["Home", "Documents", "Projects", "FluXent"]
folders = ["Folder " <> shown i | i <- [1 .. 150 :: Int]]

update :: Msg -> State -> State
update (Click i) _ = State i

view :: State -> El Msg
view (State clicked') =
  column
    [gap 20, items #stretch]
    [ pageHeader "BreadcrumbBar" "Shows the path to the current location. Every crumb posts ItemClicked."
    , example "A four-segment breadcrumb." $ plain [breadcrumb [items crumbs, onClick Click] []]
    , example "A path with 150 segments. Open the ellipsis to scroll through the hidden folders." $
        plain [breadcrumb [w 300, items folders, onClick Click] []]
    , text (if clicked' >= 0 then "Last clicked segment: " <> shown (clicked' + 1) else "Click a crumb to navigate.") [fontsize 13]
    ]

page :: PageDef
page = PageDef (State (-1)) update view
