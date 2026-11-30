{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Rating (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (clear, readonly)

newtype State = State Double

newtype Msg = Rate Double

update :: Msg -> State -> State
update (Rate v) _ = State v

view :: State -> El Msg
view (State v) =
  column
    [gap 20, items #stretch]
    [ pageHeader "RatingControl" "A star strip: hovering previews the prospective rating under the pointer, a click commits, and re-clicking the current rating clears it back to unset (-1)."
    , example "An interactive RatingControl with a caption." $
        demo
          [rating [value v, clear True, text' "Your rating", onRating (\(RatingEvent r _) -> Rate r)]]
          (if v >= 0 then "Value: " <> fixed 0 v else "Unset (-1). Click a star to rate.")
    , example "Read-only, displaying a fractional average as a partial fill." $
        demo [rating [value 3.5, readonly True, text' "154 ratings"]] "Value: 3.5"
    ]

page :: PageDef
page = PageDef (State (-1)) update view
