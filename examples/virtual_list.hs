{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

import qualified Data.Text as T
import GHC.Generics (Generic)
import qualified Xent.Hot as H
import Xent.Prelude
import Xent.Attr (mode, virtualItems)

newtype Msg = Select Int

newtype Model = Model {chosen :: Int}
  deriving stock (Generic)
  deriving anyclass (H.HotModel)

update :: Msg -> Model -> Model
update (Select i) _ = Model i

row' :: Int -> El Msg
row' i =
  row [gap 12, items #center]
    [ text (T.pack (show i)) [w 72, fontsize 12]
    , text ("Item number " <> T.pack (show i)) [fontsize 14]
    ]

view :: Model -> El Msg
view m =
  column [grow 1, gap 12, p 32]
    [ text "100,000 rows" [fontsize 28, fontweight #semiBold]
    , text status []
    , list [grow 1, itemh 40, mode #single, sel (chosen m), onSelect Select, virtualItems 100000 row'] []
    ]
  where
    status
      | chosen m >= 0 = "Selected row: " <> T.pack (show (chosen m))
      | otherwise = "Nothing selected yet."

app :: H.App Model Msg
app = H.App defaultWindow {title = "hsxent virtual list"} (Model (-1)) update view

main :: IO ()
main = H.runApp app
