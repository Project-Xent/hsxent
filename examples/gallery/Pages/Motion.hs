{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Motion (page) where

import Data.Bits (complement, shiftL, xor, (.&.), (.|.))
import qualified Data.List as L
import Common
import Pages.Def
import System.IO.Unsafe (unsafePerformIO)
import Data.Word (Word32)
import Xent.Prelude
import Xent.Attr (is_back, page_key, transition)

data State = State
  { impMask :: Word32
  , impStep :: Int
  , themeKind :: ThemeTransitionKind
  , itemIds :: [Int]
  , itemNext :: Int
  , frameKind :: NavTransitionKind
  , framePage :: Int
  , frameBack :: Bool
  , connKind :: ConnectedKind
  , connDetail :: Bool
  , reducedOverride :: Int
  }

data Msg
  = ImpMask Word32
  | ImpState Int
  | Theme ThemeTransitionKind
  | ItemAdd
  | ItemRemove
  | ItemShuffle
  | FrameKind NavTransitionKind
  | FrameStep Int
  | ConnKind ConnectedKind
  | ConnToggle
  | Reduced Int

bit :: Int -> Word32
bit n = 1 `shiftL` n

opacityBit, translateX, translateY, scaleX, scaleY, rotationBit, backgroundBit, borderBit, radiusBit, allBits :: Word32
opacityBit = bit 0
translateX = bit 1
translateY = bit 2
scaleX = bit 3
scaleY = bit 4
rotationBit = bit 5
backgroundBit = bit 6
borderBit = bit 7
radiusBit = bit 8
allBits = 0x1FF

titles :: [Text]
titles = ["Alpha", "Beta", "Gamma", "Delta"]

step :: Msg -> State -> State
step (ImpMask m) s = s {impMask = impMask s `xor` m}
step (ImpState n) s = s {impStep = n}
step (Theme k) s = s {themeKind = k}
step ItemAdd s
  | length (itemIds s) < 8 = s {itemIds = itemIds s ++ [itemNext s], itemNext = itemNext s + 1}
  | otherwise = s
step ItemRemove s = s {itemIds = L.take (length (itemIds s) - 1) (itemIds s)}
step ItemShuffle s = case itemIds s of
  (x : xs@(_ : _)) -> s {itemIds = xs ++ [x]}
  _ -> s
step (FrameKind k) s = s {frameKind = k}
step (FrameStep d) s = s {frameBack = d < 0, framePage = (framePage s + (if d < 0 then 3 else 1)) `mod` 4}
step (ConnKind k) s = s {connKind = k}
step ConnToggle s = s {connDetail = not (connDetail s)}
step (Reduced v) s = s {reducedOverride = v}

update :: Msg -> State -> (State, IO ())
update msg s = (step msg s, effect)
  where
    effect = case msg of
      Reduced v -> setAnimations v
      _ -> pure ()

pill :: Text -> Bool -> msg -> El msg
pill label' active msg = button label' [style (if active then #accent else #standard), onInvoke msg]

rgba :: Word32 -> Word32 -> Word32 -> Word32 -> Word32
rgba r g b a = (r `shiftL` 24) .|. (g `shiftL` 16) .|. (b `shiftL` 8) .|. a

implicitStyle :: Int -> Style
implicitStyle 1 =
  noStyle
    { styleOpacity = Just 0.72, styleTx = Just 110, styleTy = Just 0, styleSx = Just 1.12, styleSy = Just 1.12, styleRotation = Just 0
    , styleBg = Just (rgba 0xC2 0x39 0xB3 0xCC), styleBorder = Just (rgba 0xFF 0x8C 0x00 0xFF), styleRadius = Just 18
    }
implicitStyle 2 =
  noStyle
    { styleOpacity = Just 0.95, styleTx = Just 210, styleTy = Just 8, styleSx = Just 0.92, styleSy = Just 0.92, styleRotation = Just 8
    , styleBg = Just (rgba 0x00 0x82 0x72 0xD8), styleBorder = Just (rgba 0x50 0xE6 0xFF 0xFF), styleRadius = Just 28
    }
implicitStyle _ =
  noStyle
    { styleOpacity = Just 1, styleTx = Just 0, styleTy = Just 0, styleSx = Just 1, styleSy = Just 1, styleRotation = Just 0
    , styleBg = Just (rgba 0x00 0x78 0xD4 0xCC), styleBorder = Just (rgba 0x60 0xCD 0xFF 0xFF), styleRadius = Just 8
    }

implicitSection :: State -> El Msg
implicitSection s =
  example "Implicit Property Transitions (click states rapidly to verify mid-flight retargeting)" $
    column
      [gap 10]
      [ row
          [gap 6, wrap #wrap]
          [ pill "Opacity" (impMask s .&. opacityBit /= 0) (ImpMask opacityBit)
          , pill "Translate" (impMask s .&. translateX /= 0) (ImpMask (translateX .|. translateY))
          , pill "Scale" (impMask s .&. scaleX /= 0) (ImpMask (scaleX .|. scaleY))
          , pill "Rotation" (impMask s .&. rotationBit /= 0) (ImpMask rotationBit)
          , pill "Brush" (impMask s .&. backgroundBit /= 0) (ImpMask (backgroundBit .|. borderBit))
          , pill "Radius" (impMask s .&. radiusBit /= 0) (ImpMask radiusBit)
          ]
      , row [gap 8] [pill "State A" (impStep s == 0) (ImpState 0), pill "State B" (impStep s == 1) (ImpState 1), pill "State C" (impStep s == 2) (ImpState 2)]
      , motion
          noMotion {motionMask = impMask s}
          (styled (implicitStyle (impStep s)) (card [w 180, h 64, px 14, py 10, items #center] [text "Implicit Target" [fontsize 13, fontweight #semiBold]]))
      ]

enterExitSection :: State -> El Msg
enterExitSection s =
  example "Enter, Exit & Reorder Theme Transitions (with PVL stagger & unloading ghost storage)" $
    column
      [gap 10]
      [ row
          [gap 6, wrap #wrap]
          [ pill "Entrance" (themeKind s == toEnum 1) (Theme (toEnum 1))
          , pill "AddDelete" (themeKind s == toEnum 2) (Theme (toEnum 2))
          , pill "Content" (themeKind s == toEnum 3) (Theme (toEnum 3))
          , pill "Reorder" (themeKind s == toEnum 4) (Theme (toEnum 4))
          , pill "Popup" (themeKind s == toEnum 5) (Theme (toEnum 5))
          ]
      , row [gap 8] [button "Add item" [onInvoke ItemAdd], button "Remove last" [onInvoke ItemRemove], button "Shift order" [onInvoke ItemShuffle]]
      , row
          [gap 8, wrap #wrap]
          [ motion noMotion {motionEnterExit = Just (fromIntegral (fromEnum (themeKind s)))} (card [keyText ("motion-item-" <> shown i), px 12, py 8] [text ("Item #" <> shown i) [fontsize 13]])
          | i <- itemIds s
          ]
      ]

frameSection :: State -> El Msg
frameSection s =
  example "Frame NavigationTransitionInfo (all 6 WinUI transition kinds & Back direction)" $
    column
      [gap 10]
      [ row [gap 6, wrap #wrap] [pill name (frameKind s == toEnum n) (FrameKind (toEnum n)) | (n, name) <- zip [0 ..] ["Entrance", "SlideRight", "SlideLeft", "SlideBottom", "DrillIn", "Suppress"]]
      , row [gap 8] [button "Back" [onInvoke (FrameStep (-1))], button "Next page" [style #accent, onInvoke (FrameStep 1)]]
      , frame
          [w 480, h 90, transition (frameKind s), is_back (frameBack s), page_key (idx + 1)]
          [ card
              [keyText ("sub-" <> shown idx), gap 4, px 16, py 14]
              [ text ("Subpage " <> (titles !! idx)) [fontsize 16, fontweight #semiBold]
              , text (if frameBack s then "Direction: Back" else "Direction: Forward") [fontsize 12]
              ]
          ]
      ]
  where
    idx = framePage s `mod` 4

connectedSection :: State -> El Msg
connectedSection s =
  example "Connected Animation (Gravity dip & shadow, Direct, Basic + coordinated elements)" $
    column
      [gap 10]
      [ row
          [keyText "conn-modes", gap 6]
          [ pill "Gravity" (connKind s == toEnum 0) (ConnKind (toEnum 0))
          , pill "Direct" (connKind s == toEnum 1) (ConnKind (toEnum 1))
          , pill "Basic" (connKind s == toEnum 2) (ConnKind (toEnum 2))
          , button (if connDetail s then "Collapse" else "Expand detail") [style #accent, onInvoke ConnToggle]
          ]
      , content
      ]
  where
    hero =
      connected "motion-hero" (connKind s) $
        styled
          noStyle {styleBg = Just (rgba 0x00 0x78 0xD4 0xE0), styleRadius = Just 10}
          (card [w (if connDetail s then 200 else 96), h (if connDetail s then 100 else 64), px 12, py 10] [text "Hero" [fontsize 13, fontweight #semiBold]])
    content
      | connDetail s =
          row
            [keyText "conn-detail", gap 24, py 18, items #center]
            [ connectedCoord "motion-hero" (column [w 220, gap 4] [text "Coordinated Details" [fontsize 15, fontweight #semiBold], text "Flies along alongside the hero element" [fontsize 12]])
            , hero
            ]
      | otherwise =
          row [keyText "conn-thumb", gap 16, py 18, items #center] [hero, text "Thumbnail state - select a mode and click Expand detail" [fontsize 12]]

reducedSection :: State -> El Msg
reducedSection s =
  example "Reduced Motion (UISettings.AnimationsEnabled)" $
    row
      [gap 8, items #center]
      [ pill "System" (reducedOverride s < 0) (Reduced (-1))
      , pill "Force Off" (reducedOverride s == 0) (Reduced 0)
      , pill "Force On" (reducedOverride s == 1) (Reduced 1)
      , output (if unsafePerformIO animationsEnabled then "Active: Enabled" else "Active: Reduced Motion (Disabled)")
      ]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "Motion" "Implicit property transitions, enter/exit/reorder theme transitions, Frame NavigationTransitionInfo, ConnectedAnimation, and UISettings.AnimationsEnabled."
    , implicitSection s
    , enterExitSection s
    , frameSection s
    , connectedSection s
    , reducedSection s
    ]

page :: PageDef
page = PageDefIO (State allBits 0 (toEnum 1) [1, 2, 3] 4 (toEnum 1) 0 False (toEnum 0) False (-1)) update view
