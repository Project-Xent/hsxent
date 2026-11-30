{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.ColorPicker (page) where

import Common
import Data.Word (Word32)
import Pages.Def
import Xent.Prelude
import Xent.Attr (alpha, color)

data State = State Word32 Word32

data Msg = Solid Int | Alpha Int

update :: Msg -> State -> State
update (Solid v) (State _ a) = State (fromIntegral v) a
update (Alpha v) (State s _) = State s (fromIntegral v)

view :: State -> El Msg
view (State solid alpha') =
  column
    [gap 20, items #stretch]
    [ pageHeader "ColorPicker" "A spectrum, a hue slider and channel inputs. Drag in the spectrum or type a value; the color updates live."
    , example "A ColorPicker without alpha." $ demo [colorpicker [color solid, onValue Solid]] ("#" <> hex8 solid)
    , example "With the alpha channel enabled." $ demo [colorpicker [color alpha', alpha True, onValue Alpha]] ("#" <> hex8 alpha')
    ]

page :: PageDef
page = PageDef (State 0x0078D4FF 0xE81123C0) update view
