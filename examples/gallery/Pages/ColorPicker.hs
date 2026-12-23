{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ColorPicker (page) where

import Common
import Data.Word (Word32)
import Pages.Def
import Xent.Prelude
import Xent.Attr (alpha, channelinputvis, color, hasprevcolor, maxhue, minhue, morebutton, prevcolor, spectrum, spectrumshape, spectrumvis)

data State = State {solid :: Word32, withAlpha :: Word32, ring :: Word32, boxShape :: Bool, hideSpectrum :: Bool}

data Msg = Solid Int | Alpha Int | Ring Int | BoxShape Bool | HideSpectrum Bool

update :: Msg -> State -> State
update (Solid v) s = s {solid = fromIntegral v}
update (Alpha v) s = s {withAlpha = fromIntegral v}
update (Ring v) s = s {ring = fromIntegral v}
update (BoxShape v) s = s {boxShape = v}
update (HideSpectrum v) s = s {hideSpectrum = v}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "ColorPicker" "A spectrum, a hue slider and channel inputs. Drag in the spectrum or type a value; the color updates live."
    , example "A ColorPicker without alpha." $ demo [colorpicker [color (solid s), onValue Solid]] ("#" <> hex8 (solid s))
    , example "With the alpha channel enabled." $ demo [colorpicker [color (withAlpha s), alpha True, onValue Alpha]] ("#" <> hex8 (withAlpha s))
    , example "Ring spectrum, PreviousColor, Hue range (180..300), More button, and section visibility." $
        demo
          [ column
              [gap 12]
              [ row
                  [gap 16, wrap #wrap]
                  [checkbox "Box shape" [checked (boxShape s), onChange BoxShape], checkbox "Hide spectrum" [checked (hideSpectrum s), onChange HideSpectrum]]
              , colorpicker
                  [ color (ring s)
                  , prevcolor 0x10B981FF
                  , hasprevcolor True
                  , morebutton True
                  , spectrumvis (not (hideSpectrum s))
                  , channelinputvis False
                  , spectrumshape (if boxShape s then #box else #ring)
                  , spectrum #hueValue
                  , minhue 180
                  , maxhue 300
                  , onValue Ring
                  ]
              ]
          ]
          ("#" <> hex8 (ring s))
    ]

page :: PageDef
page = PageDef (State 0x0078D4FF 0xE81123C0 0x3B82F6FF False False) update view
