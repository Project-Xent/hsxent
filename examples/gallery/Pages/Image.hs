{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Image (page) where

import Assets
import Common
import Data.Word (Word64)
import Pages.Def
import Xent.Prelude
import Xent.Attr (fit, nb, nl, nr, nt, src)

data State = State

data Msg

update :: Msg -> State -> State
update _ s = s

stretchCol :: Word64 -> Text -> Text -> El msg
stretchCol source _ label' = column [gap 6] [image [w 180, h 110, src source, fit #uniform], text label' [fontsize 12]]

stretchColFit :: Word64 -> El msg -> Text -> El msg
stretchColFit _ img label' = column [gap 6] [img, text label' [fontsize 12]]

labeled :: El msg -> Text -> El msg
labeled img label' = column [gap 6] [img, text label' [fontsize 12]]

view :: State -> El Msg
view _ =
  column
    [gap 20, items #stretch]
    [ pageHeader "Image" "WIC-decoded images with the WinUI stretch modes."
    , example "The same source under each Stretch mode." $
        cardOf
          [ row
              [gap 24, wrap #wrap]
              [ labeled (image [w 180, h 110, src wallpaper, fit #uniform]) "Uniform"
              , labeled (image [w 180, h 110, src wallpaper, fit #fill]) "Fill"
              , labeled (image [w 180, h 110, src wallpaper, fit #uniformToFill]) "UniformToFill"
              ]
          ]
    , example "No Width or Height: each image measures to its natural size once its header is decoded off the UI thread." $
        cardOf
          [ row
              [gap 24, wrap #wrap, items #end]
              [ labeled (image [src (asset "logo.svg"), fit #uniform]) "SVG"
              , labeled (image [src (asset "spinner.gif"), fit #uniform]) "Animated GIF"
              , labeled (image [src (asset "bounce.png"), fit #uniform]) "APNG"
              , labeled (image [w 192, h 192, src (asset "logo.svg"), fit #uniform]) "SVG at 192 × 192"
              ]
          ]
    , example "NineGrid = 12: corners keep their size, edges and center stretch." $
        cardOf
          [ row
              [gap 24, wrap #wrap]
              [ labeled (image [w 240, h 80, src (asset "frame.png"), fit #fill]) "Fill"
              , labeled (image [w 240, h 80, src (asset "frame.png"), fit #fill, nl 12, nt 12, nr 12, nb 12]) "Fill + NineGrid"
              ]
          ]
    ]

page :: PageDef
page = PageDef State update view
