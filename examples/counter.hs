{-# LANGUAGE DeriveAnyClass #-}
{-# LANGUAGE DerivingStrategies #-}
{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

import qualified Data.Text as T
import GHC.Generics (Generic)
import qualified Xent.Hot as H
import Xent.Prelude

data Msg = Inc | Dec | Reset

newtype Model = Model {count :: Int}
  deriving stock (Generic)
  deriving anyclass (H.HotModel)

update :: Msg -> Model -> Model
update Inc m = m {count = count m + 1}
update Dec m = m {count = count m - 1}
update Reset _ = Model 0

view :: Model -> El Msg
view m =
  column [grow 1, gap 16, p 32, items #start]
    [ text "Counter" [fontsize 28, fontweight #semiBold]
    , text ("Value: " <> T.pack (show (count m))) [fontsize 20]
    , row [gap 8, items #center]
        [ button "−" [w 48, onInvoke Dec]
        , button "+" [w 48, style #accent, onInvoke Inc]
        , button "Reset" [style #subtle, onInvoke Reset]
        ]
    ]

app :: H.App Model Msg
app = H.App defaultWindow {title = "hsxent counter"} (Model 0) update view

main :: IO ()
main = H.runApp app
