{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Materials (State, withBackdrop, page) where

import qualified Backdrop
import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude

newtype State = State Int

newtype Msg = Pick Int

modeNames, dwm, what :: [Text]
modeNames = ["None", "Mica", "Mica Alt", "Acrylic"]
dwm = ["DWMSBT_NONE", "DWMSBT_MAINWINDOW", "DWMSBT_TABBEDWINDOW", "DWMSBT_TRANSIENTWINDOW"]
what =
  [ "No material: the window paints solid_background and is fully opaque."
  , "Mica: the desktop wallpaper is blurred behind the window."
  , "Mica Alt (Tabbed): Mica with a stronger tint, for tabbed shells."
  , "Acrylic: a live blur of whatever sits behind the window."
  ]

withBackdrop :: Int -> State
withBackdrop = State

update :: Msg -> State -> (State, IO ())
update (Pick i) s
  | i >= 0 && i < 4 = (State i, Backdrop.apply i)
  | otherwise = (s, pure ())

choice :: Int -> Int -> El Msg
choice current i = button (modeNames !! i) [style (if current == i then #accent else #standard), onInvoke (Pick i)]

patch :: Bool -> Text -> Text -> El msg
patch isCard caption note
  | isCard = card [grow 1, gap 6, padding 16 14 16 14] kids
  | otherwise = column [grow 1, gap 6, padding 16 14 16 14] kids
  where
    kids = [text caption [fontsize 14, fontweight #semiBold], text note [fontsize 12]]

view :: State -> El Msg
view (State current) =
  column
    [gap 20, items #stretch]
    [ pageHeader "Materials" "System backdrops (Mica, Mica Alt, Acrylic) applied to the real window. These are DWM materials: Fluxent asks for one, then keeps the client area transparent wherever nothing is painted."
    , example "Backdrop" $ row [gap 8, items #center, wrap #wrap] [choice current i | i <- [0 .. 3]]
    , column
        [gap 4]
        [ text ("Active: " <> (modeNames !! cur) <> "  (" <> (dwm !! cur) <> ")") [fontsize 13, fontweight #semiBold]
        , text (what !! cur) [fontsize 12]
        ]
    , example "See-through vs painted" $
        row
          [gap 12, items #stretch, fill True]
          [ patch False "Bare page" "Nothing paints here - the backdrop is the background."
          , patch True "Card" "Cards paint card_bg_default, which hides the material."
          ]
    , text "The backdrop belongs to the window, not to elements inside it: anything that paints an opaque background covers it. Requires Windows 11 22H2 (build 22621) or newer; below that Fluxent clamps the backdrop to None. Your choice is written to fluxent-gallery.ini under LOCALAPPDATA and restored on the next run." [fontsize 12]
    ]
  where
    cur = P.max 0 (P.min 3 current)

page :: PageDef
page = PageDefIO (State Backdrop.defaultIndex) update view
