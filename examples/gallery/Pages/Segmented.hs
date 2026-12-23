{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Segmented (page) where

import Common
import Pages.Def
import Xent.Attr (dir, mode)
import Xent.Prelude

data State = State [Int] [SelRange]

data Msg = Select Int Int | Ranges [SelRange]

labeled, icons, plainText :: [Segment]
labeled = [(segment name) {segmentIcon = Just glyph} | (name, glyph) <- [("All", "List"), ("Music", "MusicNote"), ("Video", "Video"), ("Photos", "Pictures")]]
icons = [i {segmentText = Nothing, segmentTip = segmentText i} | i <- labeled]
plainText = [segment "Day", segment "Week", segment "Month", (segment "Year") {segmentDisabled = True}]

update :: Msg -> State -> State
update (Select strip' index) (State xs rs) = State [if n == strip' then index else v | (n, v) <- zip [0 ..] xs] rs
update (Ranges rs) (State xs _) = State xs rs

status :: [Segment] -> Int -> Text
status segments i
  | i < 0 || i >= length segments = "Nothing selected yet"
  | otherwise = "Selected: " <> maybe "" id (firstJust (segmentText item) (segmentTip item))
  where
    item = segments !! i
    firstJust (Just t) _ = Just t
    firstJust Nothing t = t

view :: State -> El Msg
view (State selected ranges) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Segmented" "A compact set of mutually exclusive or combinable options in one strip."
    , strip 0 "Icon and text items; nothing is selected until you pick one." labeled []
    , strip 1 "Icon-only items with tooltips." icons []
    , strip 2 "Text-only items; the last one is disabled." plainText []
    , strip 3 "A vertical strip stacks the icon above the text." labeled [dir #column]
    , strip 4 "The Pivot style." plainText [style #pivot]
    , strip 5 "The Button style." labeled [style #button]
    , example "Multiple selection." $
        demo
          [segmented [items labeled, sel (-1), mode #multiple, selranges ranges, onSelectranges (Ranges . rangesItems)] []]
          ("Selected: " <> shown (selrangesCount ranges))
    ]
  where
    strip i caption segments look =
      example caption $
        demo [segmented (items segments : sel (selected !! i) : onSelect (Select i) : look) []] (status segments (selected !! i))

page :: PageDef
page = PageDef (State [-1, 0, 0, 0, 0, 0] []) update view
