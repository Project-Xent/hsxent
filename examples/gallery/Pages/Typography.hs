{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Typography (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (decorations, fontstyle, maxlines, mirrorrtl, selectable, trim)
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
    , example "Multiline wrapping, truncation, and text selection." $
        card
          [gap 12, items #stretch]
          [ text
              "Project Xent shapes DirectWrite paragraphs across scripts, wrapping cleanly inside responsive containers while preserving line metrics and baseline rhythm."
              [fontsize 14, textwrap True]
          , text
              "When vertical space is limited, setting max_lines to 2 with word_ellipsis truncates overflowing prose neatly at a word boundary without clipping stacked glyphs or descenders."
              [fontsize 14, textwrap True, maxlines 2, trim #wordEllipsis]
          , text
              "Selectable paragraph:\nDrag with the mouse or use Shift+Arrow keys and Ctrl+C to copy across multiple lines."
              [fontsize 14, textwrap True, selectable True]
          ]
    , example "Font style and decorations." $
        card
          [gap 8]
          [ text "Italic underlined sample" [fontsize 16, fontstyle #italic, decorations 1]
          , text "Strikethrough sample" [fontsize 16, decorations 2]
          ]
    ]

page :: PageDef
page = PageDef State update view
