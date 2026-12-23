{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Autosuggest (page) where

import qualified Data.List as L
import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Attr (maxlist, open)
import Xent.Prelude

data State = State Text Text Bool Bool

data Msg = Typed Text | Query Text | Open Bool

cities :: [Text]
cities =
  [ "Amsterdam", "Athens", "Auckland", "Bangkok", "Barcelona", "Beijing", "Berlin", "Boston", "Brussels", "Budapest"
  , "Cairo", "Chicago", "Dublin", "Helsinki", "Istanbul", "Jakarta", "Lisbon", "London", "Madrid", "Melbourne"
  , "Mumbai", "Munich", "Nairobi", "Oslo", "Paris", "Prague", "Rome", "Seattle", "Seoul", "Shanghai", "Singapore"
  , "Stockholm", "Sydney", "Tokyo", "Toronto", "Vienna", "Warsaw", "Zurich"
  ]

update :: Msg -> State -> State
update (Typed t) (State _ q s o) = State t q s o
update (Query t) (State x _ _ o) = State x t True o
update (Open o) (State x q s _) = State x q s o

suggestions :: Text -> [Text]
suggestions q
  | T.null q = []
  | otherwise = L.take 8 [c | c <- cities, T.isPrefixOf (T.toLower q) (T.toLower c)]

view :: State -> El Msg
view (State typed query' submitted' isOpen) =
  column
    [gap 20, items #stretch]
    [ pageHeader "AutoSuggestBox" "Typing posts the text; the model filters its data; the next frame's suggestions open the list. Down/Up preview, Enter or the query button submit."
    , example "Prefix search over city names." $
        column
          [gap 12]
          [ suggest
              "Search cities..."
              [w 320, text' typed, items (suggestions typed), icon "Search", maxlist 200, open isOpen, onOpen Open, onChange Typed, onQuery (\(QueryEvent t _) -> Query t)]
          , text (if submitted' then "Submitted: " <> query' else "Type a city name.") [fontsize 13]
          , text ("List open: " <> (if isOpen then "true" else "false")) [fontsize 13]
          ]
    ]

page :: PageDef
page = PageDef (State "" "" False False) update view
