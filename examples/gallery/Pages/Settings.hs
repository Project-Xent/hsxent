{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Settings (SettingsMsg (..), view) where

import qualified Data.Text as T
import Common
import System.IO.Unsafe (unsafePerformIO)
import Xent.Prelude
import Xent.Attr (url)

data SettingsMsg = SetRtl Bool | SetTopNav Bool

section :: Text -> Text -> [El msg] -> El msg
section title body extra =
  card [gap 4] ([text title [fontsize 16, fontweight #semiBold], text body [fontsize 13]] ++ extra)

view :: Bool -> Bool -> El SettingsMsg
view isRtl isTop =
  column
    [gap 20, items #stretch]
    [ pageHeader "Settings" "About this gallery and its environment."
    , section "App theme" ("Following the system theme: " <> theme <> " (set at startup).") []
    , section "Layout direction" "Mirrors the whole window, as an Arabic or Hebrew UI would."
        [checkbox "Right to left" [checked isRtl, onChange SetRtl]]
    , section "Navigation style" "Moves the navigation pane to the top of the window."
        [checkbox "Top navigation" [checked isTop, onChange SetTopNav]]
    , section "About" "FluXent Gallery — hsxent, the Haskell binding over retained controls."
        [link "Source code" [url "https://github.com/Project-Xent"]]
    ]
  where
    theme = if unsafePerformIO systemDark then "Dark" else "Light"
