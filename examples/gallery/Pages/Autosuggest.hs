{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Autosuggest (page) where

import qualified Data.List as L
import qualified Data.Text as T
import Common
import Pages.Def
import Xent.Prelude

data State = State Text Text Bool

data Msg = Typed Text | Query Text

cities :: [Text]
cities =
  [ "Amsterdam", "Athens", "Auckland", "Bangkok", "Barcelona", "Beijing", "Berlin", "Boston", "Brussels", "Budapest"
  , "Cairo", "Chicago", "Dublin", "Helsinki", "Istanbul", "Jakarta", "Lisbon", "London", "Madrid", "Melbourne"
  , "Mumbai", "Munich", "Nairobi", "Oslo", "Paris", "Prague", "Rome", "Seattle", "Seoul", "Shanghai", "Singapore"
  , "Stockholm", "Sydney", "Tokyo", "Toronto", "Vienna", "Warsaw", "Zurich"
  ]

update :: Msg -> State -> State
update (Typed t) (State _ q s) = State t q s
update (Query t) (State x _ _) = State x t True

suggestions :: Text -> [Text]
suggestions q
  | T.null q = []
  | otherwise = L.take 8 [c | c <- cities, T.isPrefixOf (T.toLower q) (T.toLower c)]

view :: State -> El Msg
view (State typed query' submitted') =
  column
    [gap 20, items #stretch]
    [ pageHeader "AutoSuggestBox" "Typing posts the text; the model filters its data; the next frame's suggestions open the list. Down/Up preview, Enter or the query button submit."
    , example "Prefix search over city names." $
        column
          [gap 12]
          [ suggest
              "Search cities..."
              [w 320, text' typed, items (suggestions typed), icon "Search", onChange Typed, onQuery (\(QueryEvent t _) -> Query t)]
          , text (if submitted' then "Submitted: " <> query' else "Type a city name.") [fontsize 13]
          ]
    ]

page :: PageDef
page = PageDef (State "" "" False) update view
