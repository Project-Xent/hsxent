{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

import qualified Data.Text as T
import Xent.Prelude
import Xent.Attr (appTitle, windowTitlebar)

data Step = Up | Down

data Msg = Page Int | Layout Int | Fruit Text | Counter Step

data Model = Model {page :: Int, layout :: Int, fruit :: Text, count :: Int}

update :: Msg -> Model -> Model
update (Page i) m = m {page = i}
update (Layout i) m = m {layout = i}
update (Fruit t) m = m {fruit = t}
update (Counter Up) m = m {count = count m + 1}
update (Counter Down) m = m {count = count m - 1}

counter :: Int -> El Step
counter n =
  row [gap 8, items #center]
    [ button "−" [w 40, onInvoke Down]
    , text (T.pack (show n)) [w 40]
    , button "+" [w 40, style #accent, onInvoke Up]
    ]

titles :: [Text]
titles = ["Home", "Library", "", "About"]

view :: Model -> El Msg
view m =
  nav [items pages, windowTitlebar #tall, appTitle "hsxent navigation", sel (page m), grow 1, onSelect Page]
    [ column [grow 1, gap 16, px 36, py 28]
        [ text (if page m >= 0 && page m < length titles then titles !! page m else "") [fontsize 28, fontweight #semiBold]
        , selector [items [(Just "List", "List", False), (Just "Edit", "Grid", False), (Nothing, "Disabled", True)], sel (layout m), onSelect Layout] []
        , suggest "Fruit" [focus 0, w 280, text' (fruit m), items ["apple", "banana", "cherry"], onChange Fruit]
        , fmap Counter (counter (count m))
        , static 1 (text "Built with hsxent" [fontsize 12])
        ]
    ]
  where
    pages =
      [ (navItem #item "Home") {navIcon = Just "Home"}
      , (navItem #item "Library") {navIcon = Just "List"}
      , navItem #separator ""
      , (navItem #footer "About") {navIcon = Just "Help"}
      ]

main :: IO ()
main = run defaultWindow {title = "hsxent navigation"} (Model 0 0 "" 0) update view
