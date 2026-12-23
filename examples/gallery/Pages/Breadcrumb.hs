{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Breadcrumb (page) where

import Common
import Pages.Def
import Xent.Prelude

data State = State Int Int

data Msg = Click Int | Deep Int

crumbs, folders :: [Text]
crumbs = ["Home", "Documents", "Projects", "FluXent"]
folders = ["Folder " <> shown i | i <- [1 .. 150 :: Int]]

update :: Msg -> State -> State
update (Click i) (State _ d) = State i d
update (Deep i) (State c _) = State c i

crumbText :: [Text] -> Int -> Text
crumbText names' i = if i >= 0 then "Clicked: " <> (names' !! i) else "Click a crumb to navigate."

view :: State -> El Msg
view (State clicked' deep) =
  column
    [gap 20, items #stretch]
    [ pageHeader "BreadcrumbBar" "Shows the path to the current location. Every crumb posts ItemClicked."
    , example "A four-segment breadcrumb." $ demo [breadcrumb [items crumbs, onClick Click] []] (crumbText crumbs clicked')
    , example "A path with 150 segments. Open the ellipsis to scroll through the hidden folders." $
        demo [breadcrumb [w 300, items folders, onClick Deep] []] (crumbText folders deep)
    ]

page :: PageDef
page = PageDef (State (-1) (-1)) update view
