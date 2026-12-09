{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Shapes (page) where

import Common
import qualified Data.ByteString as B
import qualified Data.Word as W
import Pages.Def (PageDef (..))
import qualified Xent.Attr as A
import Xent.Prelude

data Msg = SetStretch Int

update :: Msg -> Int -> Int
update (SetStretch i) _ = i

stretchValue :: Int -> (Stretch, Text)
stretchValue 0 = (StretchNone, "None")
stretchValue 1 = (StretchFill, "Fill")
stretchValue 3 = (StretchUniformToFill, "UniformToFill")
stretchValue _ = (StretchUniform, "Uniform")

tile :: Text -> El msg -> El msg
tile name content = column [gap 6, items #center] [cardOf [content], text name [fontsize 12]]

canvasBytes :: B.ByteString
canvasBytes =
  encodeDl
    [ DlFillRRect 0 0 360 160 12 12 0x0f172aff
    , DlFillRectGrad 12 12 336 136 (LinearGrad 12 12 348 148 0 1 0x0f172aff 0x1e3a8aff)
    , DlStrokePathGrad
        [ PMove 28 120
        , PCubic 76 22 136 22 184 92
        , PArc 48 48 0 False True 284 92
        , PLine 326 44
        ]
        (StrokeOpts 3.5 10 0 capRound capRound capRound joinMiter [])
        (LinearGrad 28 32 326 120 0 1 0x38bdf8ff 0xa855f7ff)
    , DlStrokePath
        [PMove 220 126, PQuad 276 102 332 126]
        (StrokeOpts 2.0 10 0 capRound capRound capRound joinMiter [8, 5])
        0xfbbf24ff
    ]
  where
    capRound, joinMiter :: W.Word32
    capRound = fromIntegral (fromEnum (#round :: LineCap))
    joinMiter = fromIntegral (fromEnum (#miter :: LineJoin))

view :: Int -> El Msg
view stIdx =
  let (st, label) = stretchValue stIdx
      fillGrad = LinearGrad 0 0 120 84 0 1 0x0ea5e9ff 0x6366f1ff
      strokeGrad = LinearGrad 0 0 120 84 0 1 0xf97316ff 0xec4899ff
      wave = [(8, 60), (32, 16), (60, 62), (88, 18), (112, 48)]
      star = [(50, 4), (80, 82), (6, 32), (94, 32), (20, 82)]
      btns =
        [ button name [style (if i == stIdx then #accent else #standard), onInvoke (SetStretch i)]
        | i <- [0 .. 3]
        , let (_, name) = stretchValue i
        ]
   in column
        [gap 20, items #stretch]
        [ pageHeader "Shapes & Canvas" "WinUI vector shapes (Rectangle, Ellipse, Line, Polyline, Polygon, Path) sharing XentDl geometry & gradients, plus an open Canvas recording surface."
        , example "Standard vector shapes with shared Stretch mode." $
            column
              [gap 12, items #stretch]
              [ row [gap 8, wrap #wrap] btns
              , row
                  [gap 16, wrap #wrap]
                  [ tile "Rectangle" $
                      rectangle [w 120, h 84, A.rx 14, A.ry 14, A.fillgrad fillGrad, stroke 0xffffffff, strokewidth 2]
                  , tile "Ellipse" $
                      ellipse [w 120, h 84, fill 0x10b981cc, A.strokegrad strokeGrad, strokewidth 3, stretch st]
                  , tile "Line (dashed)" $
                      line
                        [ w 120
                        , h 84
                        , A.x1 8
                        , A.y1 64
                        , A.x2 110
                        , A.y2 16
                        , stroke 0xf59e0bff
                        , strokewidth 3.5
                        , A.startcap #round
                        , A.endcap #round
                        , A.dashcap #round
                        , A.dasharray [6, 4]
                        , stretch st
                        ]
                  , tile "Polyline" $
                      polyline [w 120, h 84, A.points wave, stroke 0x38bdf8ff, strokewidth 3, A.linejoin #round, stretch st]
                  , tile "Polygon (EvenOdd)" $
                      polygon [w 120, h 84, A.points star, fill 0xa855f7b0, stroke 0xe879f9ff, strokewidth 2, A.fillrule #evenodd, stretch st]
                  , tile "Path (SVG)" $
                      path "F1 M 12 48 C 28 8, 60 8, 60 40 C 60 72, 92 72, 108 32" [w 120, h 84, A.fillgrad fillGrad, stroke 0xf43f5eff, strokewidth 2.5, stretch st]
                  ]
              , text ("Active Stretch: " <> label) [fontsize 13]
              ]
        , example "Canvas surface recording custom XentDl commands." $
            canvas [w 360, h 160, dl canvasBytes] []
        ]

page :: PageDef
page = PageDef (2 :: Int) update view
