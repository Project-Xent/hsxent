{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Rating (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (clear, glyph, readonly, unsetglyph)

data State = State Double Double

data Msg = Rate Double | Glyph Double

update :: Msg -> State -> State
update (Rate v) (State _ g) = State v g
update (Glyph g) (State v _) = State v g

rated :: Double -> Text
rated v = if v >= 0 then "Value: " <> fixed 0 v else "Unset (-1). Click a star to rate."

view :: State -> El Msg
view (State v g) =
  column
    [gap 20, items #stretch]
    [ pageHeader "RatingControl" "A star strip: hovering previews the prospective rating under the pointer, a click commits, and re-clicking the current rating clears it back to unset (-1)."
    , example "An interactive RatingControl with a caption." $
        demo
          [rating [value v, clear True, text' "Your rating", onRating (\(RatingEvent r _) -> Rate r)]]
          (rated v)
    , example "Read-only, displaying a fractional average as a partial fill." $
        demo [rating [value 3.5, readonly True, text' "154 ratings"]] "Value: 3.5"
    , example "Custom ItemInfo glyphs." $
        demo
          [rating [value g, clear True, glyph "\xEB52", unsetglyph "\xEB51", onRating (\(RatingEvent r _) -> Glyph r)]]
          (rated g)
    ]

page :: PageDef
page = PageDef (State (-1) (-1)) update view
