{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Typography (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (mirrorrtl)
import qualified Xent.A11y as A

data State = State

data Msg

update :: Msg -> State -> State
update _ s = s

ramp :: [(Text, Float, Bool)]
ramp =
  [ ("Caption — 12", 12, False)
  , ("Body — 14", 14, False)
  , ("Body Strong — 14 SemiBold", 14, True)
  , ("Body Large — 18", 18, False)
  , ("Subtitle — 20 SemiBold", 20, True)
  , ("Title — 28 SemiBold", 28, True)
  , ("Title Large — 40 SemiBold", 40, True)
  , ("Display — 68 SemiBold", 68, True)
  ]

view :: State -> El Msg
view _ =
  column
    [gap 20, items #stretch]
    [ pageHeader "Typography" "The WinUI 3 type ramp, explicit font_family, and FontIcon."
    , card [gap 10] [text label' [fontsize size, fontweight (if strong then #semiBold else #regular)] | (label', size, strong) <- ramp]
    , example "Text with explicit font_family." $
        card
          [gap 8]
          [ text "Cascadia Code — Monospace sample" [fontfamily "Cascadia Code", fontsize 16]
          , text "Consolas — Fallback monospace sample" [fontfamily "Consolas", fontsize 16]
          , text "Georgia — Serif editorial sample" [fontfamily "Georgia", fontsize 16]
          ]
    , example "FontIcon glyphs, sizes, colors, and RTL mirroring." $
        cardOf
          [ row
              [gap 16, items #center, wrap #wrap]
              [ fonticon "Home" []
              , fonticon "Settings" [a11y [A.name "Settings icon"]]
              , fonticon "Search" []
              , fonticon "Heart" [fontsize 28, fg 0xC42B1CFF]
              , fonticon "Refresh" [fontsize 28, fg 0x0078D4FF]
              , fonticon "\xE734" [fontsize 24]
              , fonticon "Forward" [mirrorrtl True]
              ]
          ]
    ]

page :: PageDef
page = PageDef State update view
