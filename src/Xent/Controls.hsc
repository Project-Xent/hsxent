{-# LANGUAGE DataKinds #-}
{-# LANGUAGE NoImplicitPrelude #-}

module Xent.Controls where

#include "xtk/xtk.h"
#include "xtk/xtk_catalog.h"

import qualified Prelude as P
import qualified Data.ByteString as B
import qualified Data.Text as T
import Data.Bits ((.&.))
import Data.Word (Word32)
import GHC.OverloadedLabels (IsLabel (..))
import Xent.Runtime (Attr, El, Value (..), XEnum (..), element, prop, withKids)

data KeyEvent = KeyEvent
  { keyCode :: !KeyCode
  , keyCtrl :: !P.Bool
  , keyShift :: !P.Bool
  , keyAlt :: !P.Bool
  , keyMeta :: !P.Bool
  , keyRepeat :: !P.Bool
  } deriving (P.Eq, P.Show)

decodeKeyEvent :: Word32 -> Word32 -> KeyEvent
decodeKeyEvent c m = KeyEvent
  { keyCode = if c P.<= P.fromIntegral (P.fromEnum (P.maxBound :: KeyCode)) then P.toEnum (P.fromIntegral c) else KeyCodeNone
  , keyCtrl = (m .&. #{const XTK_KEY_MOD_CTRL}) P./= 0
  , keyShift = (m .&. #{const XTK_KEY_MOD_SHIFT}) P./= 0
  , keyAlt = (m .&. #{const XTK_KEY_MOD_ALT}) P./= 0
  , keyMeta = (m .&. #{const XTK_KEY_MOD_META}) P./= 0
  , keyRepeat = (m .&. #{const XTK_KEY_MOD_REPEAT}) P./= 0
  }

data Direction
  = DirectionInherit
  | DirectionLtr
  | DirectionRtl
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Direction where
  toC DirectionInherit = #{const XENT_DIRECTION_INHERIT}
  toC DirectionLtr = #{const XENT_DIRECTION_LTR}
  toC DirectionRtl = #{const XENT_DIRECTION_RTL}

instance IsLabel "inherit" Direction where
  fromLabel = DirectionInherit

instance IsLabel "ltr" Direction where
  fromLabel = DirectionLtr

instance IsLabel "rtl" Direction where
  fromLabel = DirectionRtl

data FlexAlign
  = FlexAlignAuto
  | FlexAlignStart
  | FlexAlignEnd
  | FlexAlignCenter
  | FlexAlignStretch
  | FlexAlignBaseline
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FlexAlign where
  toC FlexAlignAuto = #{const XENT_FLEX_ALIGN_AUTO}
  toC FlexAlignStart = #{const XENT_FLEX_ALIGN_START}
  toC FlexAlignEnd = #{const XENT_FLEX_ALIGN_END}
  toC FlexAlignCenter = #{const XENT_FLEX_ALIGN_CENTER}
  toC FlexAlignStretch = #{const XENT_FLEX_ALIGN_STRETCH}
  toC FlexAlignBaseline = #{const XENT_FLEX_ALIGN_BASELINE}

instance IsLabel "auto" FlexAlign where
  fromLabel = FlexAlignAuto

instance IsLabel "start" FlexAlign where
  fromLabel = FlexAlignStart

instance IsLabel "end" FlexAlign where
  fromLabel = FlexAlignEnd

instance IsLabel "center" FlexAlign where
  fromLabel = FlexAlignCenter

instance IsLabel "stretch" FlexAlign where
  fromLabel = FlexAlignStretch

instance IsLabel "baseline" FlexAlign where
  fromLabel = FlexAlignBaseline

data FlexJustify
  = FlexJustifyStart
  | FlexJustifyEnd
  | FlexJustifyCenter
  | FlexJustifySpaceBetween
  | FlexJustifySpaceAround
  | FlexJustifySpaceEvenly
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FlexJustify where
  toC FlexJustifyStart = #{const XENT_FLEX_JUSTIFY_START}
  toC FlexJustifyEnd = #{const XENT_FLEX_JUSTIFY_END}
  toC FlexJustifyCenter = #{const XENT_FLEX_JUSTIFY_CENTER}
  toC FlexJustifySpaceBetween = #{const XENT_FLEX_JUSTIFY_SPACE_BETWEEN}
  toC FlexJustifySpaceAround = #{const XENT_FLEX_JUSTIFY_SPACE_AROUND}
  toC FlexJustifySpaceEvenly = #{const XENT_FLEX_JUSTIFY_SPACE_EVENLY}

instance IsLabel "start" FlexJustify where
  fromLabel = FlexJustifyStart

instance IsLabel "end" FlexJustify where
  fromLabel = FlexJustifyEnd

instance IsLabel "center" FlexJustify where
  fromLabel = FlexJustifyCenter

instance IsLabel "spaceBetween" FlexJustify where
  fromLabel = FlexJustifySpaceBetween

instance IsLabel "spaceAround" FlexJustify where
  fromLabel = FlexJustifySpaceAround

instance IsLabel "spaceEvenly" FlexJustify where
  fromLabel = FlexJustifySpaceEvenly

data FlexWrap
  = FlexWrapNoWrap
  | FlexWrapWrap
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FlexWrap where
  toC FlexWrapNoWrap = #{const XENT_FLEX_NO_WRAP}
  toC FlexWrapWrap = #{const XENT_FLEX_WRAP}

instance IsLabel "noWrap" FlexWrap where
  fromLabel = FlexWrapNoWrap

instance IsLabel "wrap" FlexWrap where
  fromLabel = FlexWrapWrap

data AccessView
  = AccessViewContent
  | AccessViewControl
  | AccessViewRaw
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum AccessView where
  toC AccessViewContent = #{const XTK_ACCESS_VIEW_CONTENT}
  toC AccessViewControl = #{const XTK_ACCESS_VIEW_CONTROL}
  toC AccessViewRaw = #{const XTK_ACCESS_VIEW_RAW}

instance IsLabel "content" AccessView where
  fromLabel = AccessViewContent

instance IsLabel "control" AccessView where
  fromLabel = AccessViewControl

instance IsLabel "raw" AccessView where
  fromLabel = AccessViewRaw

data AppBarMode
  = AppBarModeCompact
  | AppBarModeMinimal
  | AppBarModeHidden
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum AppBarMode where
  toC AppBarModeCompact = #{const XTK_APPBAR_COMPACT}
  toC AppBarModeMinimal = #{const XTK_APPBAR_MINIMAL}
  toC AppBarModeHidden = #{const XTK_APPBAR_HIDDEN}

instance IsLabel "compact" AppBarMode where
  fromLabel = AppBarModeCompact

instance IsLabel "minimal" AppBarMode where
  fromLabel = AppBarModeMinimal

instance IsLabel "hidden" AppBarMode where
  fromLabel = AppBarModeHidden

data BadgeMode
  = BadgeModeDot
  | BadgeModeNumber
  | BadgeModeIcon
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum BadgeMode where
  toC BadgeModeDot = #{const XTK_BADGE_DOT}
  toC BadgeModeNumber = #{const XTK_BADGE_NUMBER}
  toC BadgeModeIcon = #{const XTK_BADGE_ICON}

instance IsLabel "dot" BadgeMode where
  fromLabel = BadgeModeDot

instance IsLabel "number" BadgeMode where
  fromLabel = BadgeModeNumber

instance IsLabel "icon" BadgeMode where
  fromLabel = BadgeModeIcon

data ButtonStyle
  = ButtonStyleStandard
  | ButtonStyleSubtle
  | ButtonStyleText
  | ButtonStyleAccent
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ButtonStyle where
  toC ButtonStyleStandard = #{const XTK_BUTTON_STANDARD}
  toC ButtonStyleSubtle = #{const XTK_BUTTON_SUBTLE}
  toC ButtonStyleText = #{const XTK_BUTTON_TEXT}
  toC ButtonStyleAccent = #{const XTK_BUTTON_ACCENT}

instance IsLabel "standard" ButtonStyle where
  fromLabel = ButtonStyleStandard

instance IsLabel "subtle" ButtonStyle where
  fromLabel = ButtonStyleSubtle

instance IsLabel "text" ButtonStyle where
  fromLabel = ButtonStyleText

instance IsLabel "accent" ButtonStyle where
  fromLabel = ButtonStyleAccent

data CalendarDisplayMode
  = CalendarDisplayModeMonth
  | CalendarDisplayModeYear
  | CalendarDisplayModeDecade
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum CalendarDisplayMode where
  toC CalendarDisplayModeMonth = #{const XTK_CALENDAR_DISPLAY_MONTH}
  toC CalendarDisplayModeYear = #{const XTK_CALENDAR_DISPLAY_YEAR}
  toC CalendarDisplayModeDecade = #{const XTK_CALENDAR_DISPLAY_DECADE}

instance IsLabel "month" CalendarDisplayMode where
  fromLabel = CalendarDisplayModeMonth

instance IsLabel "year" CalendarDisplayMode where
  fromLabel = CalendarDisplayModeYear

instance IsLabel "decade" CalendarDisplayMode where
  fromLabel = CalendarDisplayModeDecade

data CalendarMode
  = CalendarModeSingle
  | CalendarModeNone
  | CalendarModeMultiple
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum CalendarMode where
  toC CalendarModeSingle = #{const XTK_CALENDAR_SINGLE}
  toC CalendarModeNone = #{const XTK_CALENDAR_NONE}
  toC CalendarModeMultiple = #{const XTK_CALENDAR_MULTIPLE}

instance IsLabel "single" CalendarMode where
  fromLabel = CalendarModeSingle

instance IsLabel "none" CalendarMode where
  fromLabel = CalendarModeNone

instance IsLabel "multiple" CalendarMode where
  fromLabel = CalendarModeMultiple

data Casing
  = CasingNormal
  | CasingLower
  | CasingUpper
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Casing where
  toC CasingNormal = #{const XTK_CASING_NORMAL}
  toC CasingLower = #{const XTK_CASING_LOWER}
  toC CasingUpper = #{const XTK_CASING_UPPER}

instance IsLabel "normal" Casing where
  fromLabel = CasingNormal

instance IsLabel "lower" Casing where
  fromLabel = CasingLower

instance IsLabel "upper" Casing where
  fromLabel = CasingUpper

data ClickMode
  = ClickModeRelease
  | ClickModePress
  | ClickModeHover
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ClickMode where
  toC ClickModeRelease = #{const XTK_CLICK_RELEASE}
  toC ClickModePress = #{const XTK_CLICK_PRESS}
  toC ClickModeHover = #{const XTK_CLICK_HOVER}

instance IsLabel "release" ClickMode where
  fromLabel = ClickModeRelease

instance IsLabel "press" ClickMode where
  fromLabel = ClickModePress

instance IsLabel "hover" ClickMode where
  fromLabel = ClickModeHover

data Clock
  = ClockSystem
  | ClockH12
  | ClockH24
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Clock where
  toC ClockSystem = #{const XTK_CLOCK_SYSTEM}
  toC ClockH12 = #{const XTK_CLOCK_12H}
  toC ClockH24 = #{const XTK_CLOCK_24H}

instance IsLabel "system" Clock where
  fromLabel = ClockSystem

instance IsLabel "h12" Clock where
  fromLabel = ClockH12

instance IsLabel "h24" Clock where
  fromLabel = ClockH24

data ConnectedKind
  = ConnectedKindGravity
  | ConnectedKindDirect
  | ConnectedKindBasic
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ConnectedKind where
  toC ConnectedKindGravity = #{const XTK_CONNECTED_GRAVITY}
  toC ConnectedKindDirect = #{const XTK_CONNECTED_DIRECT}
  toC ConnectedKindBasic = #{const XTK_CONNECTED_BASIC}

instance IsLabel "gravity" ConnectedKind where
  fromLabel = ConnectedKindGravity

instance IsLabel "direct" ConnectedKind where
  fromLabel = ConnectedKindDirect

instance IsLabel "basic" ConnectedKind where
  fromLabel = ConnectedKindBasic

data DialogButton
  = DialogButtonNone
  | DialogButtonPrimary
  | DialogButtonSecondary
  | DialogButtonClose
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum DialogButton where
  toC DialogButtonNone = #{const XTK_DIALOG_BUTTON_NONE}
  toC DialogButtonPrimary = #{const XTK_DIALOG_BUTTON_PRIMARY}
  toC DialogButtonSecondary = #{const XTK_DIALOG_BUTTON_SECONDARY}
  toC DialogButtonClose = #{const XTK_DIALOG_BUTTON_CLOSE}

instance IsLabel "none" DialogButton where
  fromLabel = DialogButtonNone

instance IsLabel "primary" DialogButton where
  fromLabel = DialogButtonPrimary

instance IsLabel "secondary" DialogButton where
  fromLabel = DialogButtonSecondary

instance IsLabel "close" DialogButton where
  fromLabel = DialogButtonClose

data DropOperation
  = DropOperationNone
  | DropOperationCopy
  | DropOperationMove
  | DropOperationLink
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum DropOperation where
  toC DropOperationNone = #{const XTK_DROP_NONE}
  toC DropOperationCopy = #{const XTK_DROP_COPY}
  toC DropOperationMove = #{const XTK_DROP_MOVE}
  toC DropOperationLink = #{const XTK_DROP_LINK}

instance IsLabel "none" DropOperation where
  fromLabel = DropOperationNone

instance IsLabel "copy" DropOperation where
  fromLabel = DropOperationCopy

instance IsLabel "move" DropOperation where
  fromLabel = DropOperationMove

instance IsLabel "link" DropOperation where
  fromLabel = DropOperationLink

data DynamicOverflowAction
  = DynamicOverflowActionAdding
  | DynamicOverflowActionRemoving
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum DynamicOverflowAction where
  toC DynamicOverflowActionAdding = #{const XTK_OVERFLOW_ADDING}
  toC DynamicOverflowActionRemoving = #{const XTK_OVERFLOW_REMOVING}

instance IsLabel "adding" DynamicOverflowAction where
  fromLabel = DynamicOverflowActionAdding

instance IsLabel "removing" DynamicOverflowAction where
  fromLabel = DynamicOverflowActionRemoving

data ElementLabel
  = ElementLabelDefault
  | ElementLabelCollapsed
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ElementLabel where
  toC ElementLabelDefault = #{const XTK_ELEMENT_LABEL_DEFAULT}
  toC ElementLabelCollapsed = #{const XTK_ELEMENT_LABEL_COLLAPSED}

instance IsLabel "default" ElementLabel where
  fromLabel = ElementLabelDefault

instance IsLabel "collapsed" ElementLabel where
  fromLabel = ElementLabelCollapsed

data ExpandDirection
  = ExpandDirectionDown
  | ExpandDirectionUp
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ExpandDirection where
  toC ExpandDirectionDown = #{const XTK_EXPAND_DOWN}
  toC ExpandDirectionUp = #{const XTK_EXPAND_UP}

instance IsLabel "down" ExpandDirection where
  fromLabel = ExpandDirectionDown

instance IsLabel "up" ExpandDirection where
  fromLabel = ExpandDirectionUp

data FillRule
  = FillRuleEvenodd
  | FillRuleNonzero
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FillRule where
  toC FillRuleEvenodd = #{const XTK_FILL_EVENODD}
  toC FillRuleNonzero = #{const XTK_FILL_NONZERO}

instance IsLabel "evenodd" FillRule where
  fromLabel = FillRuleEvenodd

instance IsLabel "nonzero" FillRule where
  fromLabel = FillRuleNonzero

data FlyoutPlacement
  = FlyoutPlacementTop
  | FlyoutPlacementBottom
  | FlyoutPlacementLeft
  | FlyoutPlacementRight
  | FlyoutPlacementFull
  | FlyoutPlacementTopEdgeLeft
  | FlyoutPlacementTopEdgeRight
  | FlyoutPlacementBottomEdgeLeft
  | FlyoutPlacementBottomEdgeRight
  | FlyoutPlacementLeftEdgeTop
  | FlyoutPlacementLeftEdgeBottom
  | FlyoutPlacementRightEdgeTop
  | FlyoutPlacementRightEdgeBottom
  | FlyoutPlacementAuto
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FlyoutPlacement where
  toC FlyoutPlacementTop = #{const XTK_FLYOUT_PLACE_TOP}
  toC FlyoutPlacementBottom = #{const XTK_FLYOUT_PLACE_BOTTOM}
  toC FlyoutPlacementLeft = #{const XTK_FLYOUT_PLACE_LEFT}
  toC FlyoutPlacementRight = #{const XTK_FLYOUT_PLACE_RIGHT}
  toC FlyoutPlacementFull = #{const XTK_FLYOUT_PLACE_FULL}
  toC FlyoutPlacementTopEdgeLeft = #{const XTK_FLYOUT_PLACE_TOP_EDGE_LEFT}
  toC FlyoutPlacementTopEdgeRight = #{const XTK_FLYOUT_PLACE_TOP_EDGE_RIGHT}
  toC FlyoutPlacementBottomEdgeLeft = #{const XTK_FLYOUT_PLACE_BOTTOM_EDGE_LEFT}
  toC FlyoutPlacementBottomEdgeRight = #{const XTK_FLYOUT_PLACE_BOTTOM_EDGE_RIGHT}
  toC FlyoutPlacementLeftEdgeTop = #{const XTK_FLYOUT_PLACE_LEFT_EDGE_TOP}
  toC FlyoutPlacementLeftEdgeBottom = #{const XTK_FLYOUT_PLACE_LEFT_EDGE_BOTTOM}
  toC FlyoutPlacementRightEdgeTop = #{const XTK_FLYOUT_PLACE_RIGHT_EDGE_TOP}
  toC FlyoutPlacementRightEdgeBottom = #{const XTK_FLYOUT_PLACE_RIGHT_EDGE_BOTTOM}
  toC FlyoutPlacementAuto = #{const XTK_FLYOUT_PLACE_AUTO}

instance IsLabel "top" FlyoutPlacement where
  fromLabel = FlyoutPlacementTop

instance IsLabel "bottom" FlyoutPlacement where
  fromLabel = FlyoutPlacementBottom

instance IsLabel "left" FlyoutPlacement where
  fromLabel = FlyoutPlacementLeft

instance IsLabel "right" FlyoutPlacement where
  fromLabel = FlyoutPlacementRight

instance IsLabel "full" FlyoutPlacement where
  fromLabel = FlyoutPlacementFull

instance IsLabel "topEdgeLeft" FlyoutPlacement where
  fromLabel = FlyoutPlacementTopEdgeLeft

instance IsLabel "topEdgeRight" FlyoutPlacement where
  fromLabel = FlyoutPlacementTopEdgeRight

instance IsLabel "bottomEdgeLeft" FlyoutPlacement where
  fromLabel = FlyoutPlacementBottomEdgeLeft

instance IsLabel "bottomEdgeRight" FlyoutPlacement where
  fromLabel = FlyoutPlacementBottomEdgeRight

instance IsLabel "leftEdgeTop" FlyoutPlacement where
  fromLabel = FlyoutPlacementLeftEdgeTop

instance IsLabel "leftEdgeBottom" FlyoutPlacement where
  fromLabel = FlyoutPlacementLeftEdgeBottom

instance IsLabel "rightEdgeTop" FlyoutPlacement where
  fromLabel = FlyoutPlacementRightEdgeTop

instance IsLabel "rightEdgeBottom" FlyoutPlacement where
  fromLabel = FlyoutPlacementRightEdgeBottom

instance IsLabel "auto" FlyoutPlacement where
  fromLabel = FlyoutPlacementAuto

data FlyoutShowMode
  = FlyoutShowModeAuto
  | FlyoutShowModeStandard
  | FlyoutShowModeTransient
  | FlyoutShowModeTransientDismissOnMoveAway
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FlyoutShowMode where
  toC FlyoutShowModeAuto = #{const XTK_FLYOUT_SHOW_AUTO}
  toC FlyoutShowModeStandard = #{const XTK_FLYOUT_SHOW_STANDARD}
  toC FlyoutShowModeTransient = #{const XTK_FLYOUT_SHOW_TRANSIENT}
  toC FlyoutShowModeTransientDismissOnMoveAway = #{const XTK_FLYOUT_SHOW_TRANSIENT_DISMISS_ON_MOVE_AWAY}

instance IsLabel "auto" FlyoutShowMode where
  fromLabel = FlyoutShowModeAuto

instance IsLabel "standard" FlyoutShowMode where
  fromLabel = FlyoutShowModeStandard

instance IsLabel "transient" FlyoutShowMode where
  fromLabel = FlyoutShowModeTransient

instance IsLabel "transientDismissOnMoveAway" FlyoutShowMode where
  fromLabel = FlyoutShowModeTransientDismissOnMoveAway

data FontStyle
  = FontStyleNormal
  | FontStyleOblique
  | FontStyleItalic
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FontStyle where
  toC FontStyleNormal = #{const XTK_FONT_STYLE_NORMAL}
  toC FontStyleOblique = #{const XTK_FONT_STYLE_OBLIQUE}
  toC FontStyleItalic = #{const XTK_FONT_STYLE_ITALIC}

instance IsLabel "normal" FontStyle where
  fromLabel = FontStyleNormal

instance IsLabel "oblique" FontStyle where
  fromLabel = FontStyleOblique

instance IsLabel "italic" FontStyle where
  fromLabel = FontStyleItalic

data FontWeight
  = FontWeightInherit
  | FontWeightThin
  | FontWeightExtraLight
  | FontWeightLight
  | FontWeightRegular
  | FontWeightMedium
  | FontWeightSemiBold
  | FontWeightBold
  | FontWeightExtraBold
  | FontWeightBlack
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum FontWeight where
  toC FontWeightInherit = #{const XTK_FONT_INHERIT}
  toC FontWeightThin = #{const XTK_FONT_THIN}
  toC FontWeightExtraLight = #{const XTK_FONT_EXTRA_LIGHT}
  toC FontWeightLight = #{const XTK_FONT_LIGHT}
  toC FontWeightRegular = #{const XTK_FONT_REGULAR}
  toC FontWeightMedium = #{const XTK_FONT_MEDIUM}
  toC FontWeightSemiBold = #{const XTK_FONT_SEMI_BOLD}
  toC FontWeightBold = #{const XTK_FONT_BOLD}
  toC FontWeightExtraBold = #{const XTK_FONT_EXTRA_BOLD}
  toC FontWeightBlack = #{const XTK_FONT_BLACK}

instance IsLabel "inherit" FontWeight where
  fromLabel = FontWeightInherit

instance IsLabel "thin" FontWeight where
  fromLabel = FontWeightThin

instance IsLabel "extraLight" FontWeight where
  fromLabel = FontWeightExtraLight

instance IsLabel "light" FontWeight where
  fromLabel = FontWeightLight

instance IsLabel "regular" FontWeight where
  fromLabel = FontWeightRegular

instance IsLabel "medium" FontWeight where
  fromLabel = FontWeightMedium

instance IsLabel "semiBold" FontWeight where
  fromLabel = FontWeightSemiBold

instance IsLabel "bold" FontWeight where
  fromLabel = FontWeightBold

instance IsLabel "extraBold" FontWeight where
  fromLabel = FontWeightExtraBold

instance IsLabel "black" FontWeight where
  fromLabel = FontWeightBlack

data HeadingLevel
  = HeadingLevelNone
  | HeadingLevelLevel1
  | HeadingLevelLevel2
  | HeadingLevelLevel3
  | HeadingLevelLevel4
  | HeadingLevelLevel5
  | HeadingLevelLevel6
  | HeadingLevelLevel7
  | HeadingLevelLevel8
  | HeadingLevelLevel9
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum HeadingLevel where
  toC HeadingLevelNone = #{const XTK_HEADING_NONE}
  toC HeadingLevelLevel1 = #{const XTK_HEADING_LEVEL1}
  toC HeadingLevelLevel2 = #{const XTK_HEADING_LEVEL2}
  toC HeadingLevelLevel3 = #{const XTK_HEADING_LEVEL3}
  toC HeadingLevelLevel4 = #{const XTK_HEADING_LEVEL4}
  toC HeadingLevelLevel5 = #{const XTK_HEADING_LEVEL5}
  toC HeadingLevelLevel6 = #{const XTK_HEADING_LEVEL6}
  toC HeadingLevelLevel7 = #{const XTK_HEADING_LEVEL7}
  toC HeadingLevelLevel8 = #{const XTK_HEADING_LEVEL8}
  toC HeadingLevelLevel9 = #{const XTK_HEADING_LEVEL9}

instance IsLabel "none" HeadingLevel where
  fromLabel = HeadingLevelNone

instance IsLabel "level1" HeadingLevel where
  fromLabel = HeadingLevelLevel1

instance IsLabel "level2" HeadingLevel where
  fromLabel = HeadingLevelLevel2

instance IsLabel "level3" HeadingLevel where
  fromLabel = HeadingLevelLevel3

instance IsLabel "level4" HeadingLevel where
  fromLabel = HeadingLevelLevel4

instance IsLabel "level5" HeadingLevel where
  fromLabel = HeadingLevelLevel5

instance IsLabel "level6" HeadingLevel where
  fromLabel = HeadingLevelLevel6

instance IsLabel "level7" HeadingLevel where
  fromLabel = HeadingLevelLevel7

instance IsLabel "level8" HeadingLevel where
  fromLabel = HeadingLevelLevel8

instance IsLabel "level9" HeadingLevel where
  fromLabel = HeadingLevelLevel9

data ImageStretch
  = ImageStretchNone
  | ImageStretchFill
  | ImageStretchUniform
  | ImageStretchUniformToFill
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ImageStretch where
  toC ImageStretchNone = #{const XTK_IMAGE_NONE}
  toC ImageStretchFill = #{const XTK_IMAGE_FILL}
  toC ImageStretchUniform = #{const XTK_IMAGE_UNIFORM}
  toC ImageStretchUniformToFill = #{const XTK_IMAGE_UNIFORM_TO_FILL}

instance IsLabel "none" ImageStretch where
  fromLabel = ImageStretchNone

instance IsLabel "fill" ImageStretch where
  fromLabel = ImageStretchFill

instance IsLabel "uniform" ImageStretch where
  fromLabel = ImageStretchUniform

instance IsLabel "uniformToFill" ImageStretch where
  fromLabel = ImageStretchUniformToFill

data InfoBarSeverity
  = InfoBarSeverityInformational
  | InfoBarSeveritySuccess
  | InfoBarSeverityWarning
  | InfoBarSeverityError
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum InfoBarSeverity where
  toC InfoBarSeverityInformational = #{const XTK_INFOBAR_INFORMATIONAL}
  toC InfoBarSeveritySuccess = #{const XTK_INFOBAR_SUCCESS}
  toC InfoBarSeverityWarning = #{const XTK_INFOBAR_WARNING}
  toC InfoBarSeverityError = #{const XTK_INFOBAR_ERROR}

instance IsLabel "informational" InfoBarSeverity where
  fromLabel = InfoBarSeverityInformational

instance IsLabel "success" InfoBarSeverity where
  fromLabel = InfoBarSeveritySuccess

instance IsLabel "warning" InfoBarSeverity where
  fromLabel = InfoBarSeverityWarning

instance IsLabel "error" InfoBarSeverity where
  fromLabel = InfoBarSeverityError

data KeyCode
  = KeyCodeNone
  | KeyCodeBackspace
  | KeyCodeTab
  | KeyCodeEnter
  | KeyCodeShift
  | KeyCodeControl
  | KeyCodeAlt
  | KeyCodeMeta
  | KeyCodeCapsLock
  | KeyCodeEscape
  | KeyCodeSpace
  | KeyCodePageUp
  | KeyCodePageDown
  | KeyCodeEnd
  | KeyCodeHome
  | KeyCodeLeft
  | KeyCodeUp
  | KeyCodeRight
  | KeyCodeDown
  | KeyCodeInsert
  | KeyCodeDelete
  | KeyCodeD0
  | KeyCodeD1
  | KeyCodeD2
  | KeyCodeD3
  | KeyCodeD4
  | KeyCodeD5
  | KeyCodeD6
  | KeyCodeD7
  | KeyCodeD8
  | KeyCodeD9
  | KeyCodeA
  | KeyCodeB
  | KeyCodeC
  | KeyCodeD
  | KeyCodeE
  | KeyCodeF
  | KeyCodeG
  | KeyCodeH
  | KeyCodeI
  | KeyCodeJ
  | KeyCodeK
  | KeyCodeL
  | KeyCodeM
  | KeyCodeN
  | KeyCodeO
  | KeyCodeP
  | KeyCodeQ
  | KeyCodeR
  | KeyCodeS
  | KeyCodeT
  | KeyCodeU
  | KeyCodeV
  | KeyCodeW
  | KeyCodeX
  | KeyCodeY
  | KeyCodeZ
  | KeyCodeNumpad0
  | KeyCodeNumpad1
  | KeyCodeNumpad2
  | KeyCodeNumpad3
  | KeyCodeNumpad4
  | KeyCodeNumpad5
  | KeyCodeNumpad6
  | KeyCodeNumpad7
  | KeyCodeNumpad8
  | KeyCodeNumpad9
  | KeyCodeMultiply
  | KeyCodeAdd
  | KeyCodeSubtract
  | KeyCodeDecimal
  | KeyCodeDivide
  | KeyCodeF1
  | KeyCodeF2
  | KeyCodeF3
  | KeyCodeF4
  | KeyCodeF5
  | KeyCodeF6
  | KeyCodeF7
  | KeyCodeF8
  | KeyCodeF9
  | KeyCodeF10
  | KeyCodeF11
  | KeyCodeF12
  | KeyCodeMinus
  | KeyCodeEqual
  | KeyCodeBracketLeft
  | KeyCodeBracketRight
  | KeyCodeBackslash
  | KeyCodeSemicolon
  | KeyCodeQuote
  | KeyCodeComma
  | KeyCodePeriod
  | KeyCodeSlash
  | KeyCodeGrave
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum KeyCode where
  toC KeyCodeNone = #{const XTK_KEY_CODE_NONE}
  toC KeyCodeBackspace = #{const XTK_KEY_CODE_BACKSPACE}
  toC KeyCodeTab = #{const XTK_KEY_CODE_TAB}
  toC KeyCodeEnter = #{const XTK_KEY_CODE_ENTER}
  toC KeyCodeShift = #{const XTK_KEY_CODE_SHIFT}
  toC KeyCodeControl = #{const XTK_KEY_CODE_CONTROL}
  toC KeyCodeAlt = #{const XTK_KEY_CODE_ALT}
  toC KeyCodeMeta = #{const XTK_KEY_CODE_META}
  toC KeyCodeCapsLock = #{const XTK_KEY_CODE_CAPS_LOCK}
  toC KeyCodeEscape = #{const XTK_KEY_CODE_ESCAPE}
  toC KeyCodeSpace = #{const XTK_KEY_CODE_SPACE}
  toC KeyCodePageUp = #{const XTK_KEY_CODE_PAGE_UP}
  toC KeyCodePageDown = #{const XTK_KEY_CODE_PAGE_DOWN}
  toC KeyCodeEnd = #{const XTK_KEY_CODE_END}
  toC KeyCodeHome = #{const XTK_KEY_CODE_HOME}
  toC KeyCodeLeft = #{const XTK_KEY_CODE_LEFT}
  toC KeyCodeUp = #{const XTK_KEY_CODE_UP}
  toC KeyCodeRight = #{const XTK_KEY_CODE_RIGHT}
  toC KeyCodeDown = #{const XTK_KEY_CODE_DOWN}
  toC KeyCodeInsert = #{const XTK_KEY_CODE_INSERT}
  toC KeyCodeDelete = #{const XTK_KEY_CODE_DELETE}
  toC KeyCodeD0 = #{const XTK_KEY_CODE_D0}
  toC KeyCodeD1 = #{const XTK_KEY_CODE_D1}
  toC KeyCodeD2 = #{const XTK_KEY_CODE_D2}
  toC KeyCodeD3 = #{const XTK_KEY_CODE_D3}
  toC KeyCodeD4 = #{const XTK_KEY_CODE_D4}
  toC KeyCodeD5 = #{const XTK_KEY_CODE_D5}
  toC KeyCodeD6 = #{const XTK_KEY_CODE_D6}
  toC KeyCodeD7 = #{const XTK_KEY_CODE_D7}
  toC KeyCodeD8 = #{const XTK_KEY_CODE_D8}
  toC KeyCodeD9 = #{const XTK_KEY_CODE_D9}
  toC KeyCodeA = #{const XTK_KEY_CODE_A}
  toC KeyCodeB = #{const XTK_KEY_CODE_B}
  toC KeyCodeC = #{const XTK_KEY_CODE_C}
  toC KeyCodeD = #{const XTK_KEY_CODE_D}
  toC KeyCodeE = #{const XTK_KEY_CODE_E}
  toC KeyCodeF = #{const XTK_KEY_CODE_F}
  toC KeyCodeG = #{const XTK_KEY_CODE_G}
  toC KeyCodeH = #{const XTK_KEY_CODE_H}
  toC KeyCodeI = #{const XTK_KEY_CODE_I}
  toC KeyCodeJ = #{const XTK_KEY_CODE_J}
  toC KeyCodeK = #{const XTK_KEY_CODE_K}
  toC KeyCodeL = #{const XTK_KEY_CODE_L}
  toC KeyCodeM = #{const XTK_KEY_CODE_M}
  toC KeyCodeN = #{const XTK_KEY_CODE_N}
  toC KeyCodeO = #{const XTK_KEY_CODE_O}
  toC KeyCodeP = #{const XTK_KEY_CODE_P}
  toC KeyCodeQ = #{const XTK_KEY_CODE_Q}
  toC KeyCodeR = #{const XTK_KEY_CODE_R}
  toC KeyCodeS = #{const XTK_KEY_CODE_S}
  toC KeyCodeT = #{const XTK_KEY_CODE_T}
  toC KeyCodeU = #{const XTK_KEY_CODE_U}
  toC KeyCodeV = #{const XTK_KEY_CODE_V}
  toC KeyCodeW = #{const XTK_KEY_CODE_W}
  toC KeyCodeX = #{const XTK_KEY_CODE_X}
  toC KeyCodeY = #{const XTK_KEY_CODE_Y}
  toC KeyCodeZ = #{const XTK_KEY_CODE_Z}
  toC KeyCodeNumpad0 = #{const XTK_KEY_CODE_NUMPAD0}
  toC KeyCodeNumpad1 = #{const XTK_KEY_CODE_NUMPAD1}
  toC KeyCodeNumpad2 = #{const XTK_KEY_CODE_NUMPAD2}
  toC KeyCodeNumpad3 = #{const XTK_KEY_CODE_NUMPAD3}
  toC KeyCodeNumpad4 = #{const XTK_KEY_CODE_NUMPAD4}
  toC KeyCodeNumpad5 = #{const XTK_KEY_CODE_NUMPAD5}
  toC KeyCodeNumpad6 = #{const XTK_KEY_CODE_NUMPAD6}
  toC KeyCodeNumpad7 = #{const XTK_KEY_CODE_NUMPAD7}
  toC KeyCodeNumpad8 = #{const XTK_KEY_CODE_NUMPAD8}
  toC KeyCodeNumpad9 = #{const XTK_KEY_CODE_NUMPAD9}
  toC KeyCodeMultiply = #{const XTK_KEY_CODE_MULTIPLY}
  toC KeyCodeAdd = #{const XTK_KEY_CODE_ADD}
  toC KeyCodeSubtract = #{const XTK_KEY_CODE_SUBTRACT}
  toC KeyCodeDecimal = #{const XTK_KEY_CODE_DECIMAL}
  toC KeyCodeDivide = #{const XTK_KEY_CODE_DIVIDE}
  toC KeyCodeF1 = #{const XTK_KEY_CODE_F1}
  toC KeyCodeF2 = #{const XTK_KEY_CODE_F2}
  toC KeyCodeF3 = #{const XTK_KEY_CODE_F3}
  toC KeyCodeF4 = #{const XTK_KEY_CODE_F4}
  toC KeyCodeF5 = #{const XTK_KEY_CODE_F5}
  toC KeyCodeF6 = #{const XTK_KEY_CODE_F6}
  toC KeyCodeF7 = #{const XTK_KEY_CODE_F7}
  toC KeyCodeF8 = #{const XTK_KEY_CODE_F8}
  toC KeyCodeF9 = #{const XTK_KEY_CODE_F9}
  toC KeyCodeF10 = #{const XTK_KEY_CODE_F10}
  toC KeyCodeF11 = #{const XTK_KEY_CODE_F11}
  toC KeyCodeF12 = #{const XTK_KEY_CODE_F12}
  toC KeyCodeMinus = #{const XTK_KEY_CODE_MINUS}
  toC KeyCodeEqual = #{const XTK_KEY_CODE_EQUAL}
  toC KeyCodeBracketLeft = #{const XTK_KEY_CODE_BRACKET_LEFT}
  toC KeyCodeBracketRight = #{const XTK_KEY_CODE_BRACKET_RIGHT}
  toC KeyCodeBackslash = #{const XTK_KEY_CODE_BACKSLASH}
  toC KeyCodeSemicolon = #{const XTK_KEY_CODE_SEMICOLON}
  toC KeyCodeQuote = #{const XTK_KEY_CODE_QUOTE}
  toC KeyCodeComma = #{const XTK_KEY_CODE_COMMA}
  toC KeyCodePeriod = #{const XTK_KEY_CODE_PERIOD}
  toC KeyCodeSlash = #{const XTK_KEY_CODE_SLASH}
  toC KeyCodeGrave = #{const XTK_KEY_CODE_GRAVE}

instance IsLabel "none" KeyCode where
  fromLabel = KeyCodeNone

instance IsLabel "backspace" KeyCode where
  fromLabel = KeyCodeBackspace

instance IsLabel "tab" KeyCode where
  fromLabel = KeyCodeTab

instance IsLabel "enter" KeyCode where
  fromLabel = KeyCodeEnter

instance IsLabel "shift" KeyCode where
  fromLabel = KeyCodeShift

instance IsLabel "control" KeyCode where
  fromLabel = KeyCodeControl

instance IsLabel "alt" KeyCode where
  fromLabel = KeyCodeAlt

instance IsLabel "meta" KeyCode where
  fromLabel = KeyCodeMeta

instance IsLabel "capsLock" KeyCode where
  fromLabel = KeyCodeCapsLock

instance IsLabel "escape" KeyCode where
  fromLabel = KeyCodeEscape

instance IsLabel "space" KeyCode where
  fromLabel = KeyCodeSpace

instance IsLabel "pageUp" KeyCode where
  fromLabel = KeyCodePageUp

instance IsLabel "pageDown" KeyCode where
  fromLabel = KeyCodePageDown

instance IsLabel "end" KeyCode where
  fromLabel = KeyCodeEnd

instance IsLabel "home" KeyCode where
  fromLabel = KeyCodeHome

instance IsLabel "left" KeyCode where
  fromLabel = KeyCodeLeft

instance IsLabel "up" KeyCode where
  fromLabel = KeyCodeUp

instance IsLabel "right" KeyCode where
  fromLabel = KeyCodeRight

instance IsLabel "down" KeyCode where
  fromLabel = KeyCodeDown

instance IsLabel "insert" KeyCode where
  fromLabel = KeyCodeInsert

instance IsLabel "delete" KeyCode where
  fromLabel = KeyCodeDelete

instance IsLabel "d0" KeyCode where
  fromLabel = KeyCodeD0

instance IsLabel "d1" KeyCode where
  fromLabel = KeyCodeD1

instance IsLabel "d2" KeyCode where
  fromLabel = KeyCodeD2

instance IsLabel "d3" KeyCode where
  fromLabel = KeyCodeD3

instance IsLabel "d4" KeyCode where
  fromLabel = KeyCodeD4

instance IsLabel "d5" KeyCode where
  fromLabel = KeyCodeD5

instance IsLabel "d6" KeyCode where
  fromLabel = KeyCodeD6

instance IsLabel "d7" KeyCode where
  fromLabel = KeyCodeD7

instance IsLabel "d8" KeyCode where
  fromLabel = KeyCodeD8

instance IsLabel "d9" KeyCode where
  fromLabel = KeyCodeD9

instance IsLabel "a" KeyCode where
  fromLabel = KeyCodeA

instance IsLabel "b" KeyCode where
  fromLabel = KeyCodeB

instance IsLabel "c" KeyCode where
  fromLabel = KeyCodeC

instance IsLabel "d" KeyCode where
  fromLabel = KeyCodeD

instance IsLabel "e" KeyCode where
  fromLabel = KeyCodeE

instance IsLabel "f" KeyCode where
  fromLabel = KeyCodeF

instance IsLabel "g" KeyCode where
  fromLabel = KeyCodeG

instance IsLabel "h" KeyCode where
  fromLabel = KeyCodeH

instance IsLabel "i" KeyCode where
  fromLabel = KeyCodeI

instance IsLabel "j" KeyCode where
  fromLabel = KeyCodeJ

instance IsLabel "k" KeyCode where
  fromLabel = KeyCodeK

instance IsLabel "l" KeyCode where
  fromLabel = KeyCodeL

instance IsLabel "m" KeyCode where
  fromLabel = KeyCodeM

instance IsLabel "n" KeyCode where
  fromLabel = KeyCodeN

instance IsLabel "o" KeyCode where
  fromLabel = KeyCodeO

instance IsLabel "p" KeyCode where
  fromLabel = KeyCodeP

instance IsLabel "q" KeyCode where
  fromLabel = KeyCodeQ

instance IsLabel "r" KeyCode where
  fromLabel = KeyCodeR

instance IsLabel "s" KeyCode where
  fromLabel = KeyCodeS

instance IsLabel "t" KeyCode where
  fromLabel = KeyCodeT

instance IsLabel "u" KeyCode where
  fromLabel = KeyCodeU

instance IsLabel "v" KeyCode where
  fromLabel = KeyCodeV

instance IsLabel "w" KeyCode where
  fromLabel = KeyCodeW

instance IsLabel "x" KeyCode where
  fromLabel = KeyCodeX

instance IsLabel "y" KeyCode where
  fromLabel = KeyCodeY

instance IsLabel "z" KeyCode where
  fromLabel = KeyCodeZ

instance IsLabel "numpad0" KeyCode where
  fromLabel = KeyCodeNumpad0

instance IsLabel "numpad1" KeyCode where
  fromLabel = KeyCodeNumpad1

instance IsLabel "numpad2" KeyCode where
  fromLabel = KeyCodeNumpad2

instance IsLabel "numpad3" KeyCode where
  fromLabel = KeyCodeNumpad3

instance IsLabel "numpad4" KeyCode where
  fromLabel = KeyCodeNumpad4

instance IsLabel "numpad5" KeyCode where
  fromLabel = KeyCodeNumpad5

instance IsLabel "numpad6" KeyCode where
  fromLabel = KeyCodeNumpad6

instance IsLabel "numpad7" KeyCode where
  fromLabel = KeyCodeNumpad7

instance IsLabel "numpad8" KeyCode where
  fromLabel = KeyCodeNumpad8

instance IsLabel "numpad9" KeyCode where
  fromLabel = KeyCodeNumpad9

instance IsLabel "multiply" KeyCode where
  fromLabel = KeyCodeMultiply

instance IsLabel "add" KeyCode where
  fromLabel = KeyCodeAdd

instance IsLabel "subtract" KeyCode where
  fromLabel = KeyCodeSubtract

instance IsLabel "decimal" KeyCode where
  fromLabel = KeyCodeDecimal

instance IsLabel "divide" KeyCode where
  fromLabel = KeyCodeDivide

instance IsLabel "f1" KeyCode where
  fromLabel = KeyCodeF1

instance IsLabel "f2" KeyCode where
  fromLabel = KeyCodeF2

instance IsLabel "f3" KeyCode where
  fromLabel = KeyCodeF3

instance IsLabel "f4" KeyCode where
  fromLabel = KeyCodeF4

instance IsLabel "f5" KeyCode where
  fromLabel = KeyCodeF5

instance IsLabel "f6" KeyCode where
  fromLabel = KeyCodeF6

instance IsLabel "f7" KeyCode where
  fromLabel = KeyCodeF7

instance IsLabel "f8" KeyCode where
  fromLabel = KeyCodeF8

instance IsLabel "f9" KeyCode where
  fromLabel = KeyCodeF9

instance IsLabel "f10" KeyCode where
  fromLabel = KeyCodeF10

instance IsLabel "f11" KeyCode where
  fromLabel = KeyCodeF11

instance IsLabel "f12" KeyCode where
  fromLabel = KeyCodeF12

instance IsLabel "minus" KeyCode where
  fromLabel = KeyCodeMinus

instance IsLabel "equal" KeyCode where
  fromLabel = KeyCodeEqual

instance IsLabel "bracketLeft" KeyCode where
  fromLabel = KeyCodeBracketLeft

instance IsLabel "bracketRight" KeyCode where
  fromLabel = KeyCodeBracketRight

instance IsLabel "backslash" KeyCode where
  fromLabel = KeyCodeBackslash

instance IsLabel "semicolon" KeyCode where
  fromLabel = KeyCodeSemicolon

instance IsLabel "quote" KeyCode where
  fromLabel = KeyCodeQuote

instance IsLabel "comma" KeyCode where
  fromLabel = KeyCodeComma

instance IsLabel "period" KeyCode where
  fromLabel = KeyCodePeriod

instance IsLabel "slash" KeyCode where
  fromLabel = KeyCodeSlash

instance IsLabel "grave" KeyCode where
  fromLabel = KeyCodeGrave

data LabelPosition
  = LabelPositionBottom
  | LabelPositionRight
  | LabelPositionCollapsed
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum LabelPosition where
  toC LabelPositionBottom = #{const XTK_LABEL_BOTTOM}
  toC LabelPositionRight = #{const XTK_LABEL_RIGHT}
  toC LabelPositionCollapsed = #{const XTK_LABEL_COLLAPSED}

instance IsLabel "bottom" LabelPosition where
  fromLabel = LabelPositionBottom

instance IsLabel "right" LabelPosition where
  fromLabel = LabelPositionRight

instance IsLabel "collapsed" LabelPosition where
  fromLabel = LabelPositionCollapsed

data Landmark
  = LandmarkNone
  | LandmarkCustom
  | LandmarkForm
  | LandmarkMain
  | LandmarkNavigation
  | LandmarkSearch
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Landmark where
  toC LandmarkNone = #{const XTK_LANDMARK_NONE}
  toC LandmarkCustom = #{const XTK_LANDMARK_CUSTOM}
  toC LandmarkForm = #{const XTK_LANDMARK_FORM}
  toC LandmarkMain = #{const XTK_LANDMARK_MAIN}
  toC LandmarkNavigation = #{const XTK_LANDMARK_NAVIGATION}
  toC LandmarkSearch = #{const XTK_LANDMARK_SEARCH}

instance IsLabel "none" Landmark where
  fromLabel = LandmarkNone

instance IsLabel "custom" Landmark where
  fromLabel = LandmarkCustom

instance IsLabel "form" Landmark where
  fromLabel = LandmarkForm

instance IsLabel "main" Landmark where
  fromLabel = LandmarkMain

instance IsLabel "navigation" Landmark where
  fromLabel = LandmarkNavigation

instance IsLabel "search" Landmark where
  fromLabel = LandmarkSearch

data LightDismissOverlay
  = LightDismissOverlayAuto
  | LightDismissOverlayOn
  | LightDismissOverlayOff
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum LightDismissOverlay where
  toC LightDismissOverlayAuto = #{const XTK_LIGHT_DISMISS_AUTO}
  toC LightDismissOverlayOn = #{const XTK_LIGHT_DISMISS_ON}
  toC LightDismissOverlayOff = #{const XTK_LIGHT_DISMISS_OFF}

instance IsLabel "auto" LightDismissOverlay where
  fromLabel = LightDismissOverlayAuto

instance IsLabel "on" LightDismissOverlay where
  fromLabel = LightDismissOverlayOn

instance IsLabel "off" LightDismissOverlay where
  fromLabel = LightDismissOverlayOff

data LineCap
  = LineCapFlat
  | LineCapRound
  | LineCapSquare
  | LineCapTriangle
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum LineCap where
  toC LineCapFlat = #{const XTK_CAP_FLAT}
  toC LineCapRound = #{const XTK_CAP_ROUND}
  toC LineCapSquare = #{const XTK_CAP_SQUARE}
  toC LineCapTriangle = #{const XTK_CAP_TRIANGLE}

instance IsLabel "flat" LineCap where
  fromLabel = LineCapFlat

instance IsLabel "round" LineCap where
  fromLabel = LineCapRound

instance IsLabel "square" LineCap where
  fromLabel = LineCapSquare

instance IsLabel "triangle" LineCap where
  fromLabel = LineCapTriangle

data LineJoin
  = LineJoinMiter
  | LineJoinBevel
  | LineJoinRound
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum LineJoin where
  toC LineJoinMiter = #{const XTK_JOIN_MITER}
  toC LineJoinBevel = #{const XTK_JOIN_BEVEL}
  toC LineJoinRound = #{const XTK_JOIN_ROUND}

instance IsLabel "miter" LineJoin where
  fromLabel = LineJoinMiter

instance IsLabel "bevel" LineJoin where
  fromLabel = LineJoinBevel

instance IsLabel "round" LineJoin where
  fromLabel = LineJoinRound

data ListSelMode
  = ListSelModeSingle
  | ListSelModeNone
  | ListSelModeMultiple
  | ListSelModeExtended
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ListSelMode where
  toC ListSelModeSingle = #{const XTK_LIST_SELECT_SINGLE}
  toC ListSelModeNone = #{const XTK_LIST_SELECT_NONE}
  toC ListSelModeMultiple = #{const XTK_LIST_SELECT_MULTIPLE}
  toC ListSelModeExtended = #{const XTK_LIST_SELECT_EXTENDED}

instance IsLabel "single" ListSelMode where
  fromLabel = ListSelModeSingle

instance IsLabel "none" ListSelMode where
  fromLabel = ListSelModeNone

instance IsLabel "multiple" ListSelMode where
  fromLabel = ListSelModeMultiple

instance IsLabel "extended" ListSelMode where
  fromLabel = ListSelModeExtended

data LiveSetting
  = LiveSettingOff
  | LiveSettingPolite
  | LiveSettingAssertive
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum LiveSetting where
  toC LiveSettingOff = #{const XTK_LIVE_OFF}
  toC LiveSettingPolite = #{const XTK_LIVE_POLITE}
  toC LiveSettingAssertive = #{const XTK_LIVE_ASSERTIVE}

instance IsLabel "off" LiveSetting where
  fromLabel = LiveSettingOff

instance IsLabel "polite" LiveSetting where
  fromLabel = LiveSettingPolite

instance IsLabel "assertive" LiveSetting where
  fromLabel = LiveSettingAssertive

data MenuItemKind
  = MenuItemKindNormal
  | MenuItemKindToggle
  | MenuItemKindRadio
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum MenuItemKind where
  toC MenuItemKindNormal = #{const XTK_MENU_ITEM_NORMAL}
  toC MenuItemKindToggle = #{const XTK_MENU_ITEM_TOGGLE}
  toC MenuItemKindRadio = #{const XTK_MENU_ITEM_RADIO}

instance IsLabel "normal" MenuItemKind where
  fromLabel = MenuItemKindNormal

instance IsLabel "toggle" MenuItemKind where
  fromLabel = MenuItemKindToggle

instance IsLabel "radio" MenuItemKind where
  fromLabel = MenuItemKindRadio

data NavBackButton
  = NavBackButtonAuto
  | NavBackButtonVisible
  | NavBackButtonCollapsed
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavBackButton where
  toC NavBackButtonAuto = #{const XTK_NAV_BACK_AUTO}
  toC NavBackButtonVisible = #{const XTK_NAV_BACK_VISIBLE}
  toC NavBackButtonCollapsed = #{const XTK_NAV_BACK_COLLAPSED}

instance IsLabel "auto" NavBackButton where
  fromLabel = NavBackButtonAuto

instance IsLabel "visible" NavBackButton where
  fromLabel = NavBackButtonVisible

instance IsLabel "collapsed" NavBackButton where
  fromLabel = NavBackButtonCollapsed

data NavDisplayMode
  = NavDisplayModeMinimal
  | NavDisplayModeCompact
  | NavDisplayModeExpanded
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavDisplayMode where
  toC NavDisplayModeMinimal = #{const XTK_NAV_DISPLAY_MINIMAL}
  toC NavDisplayModeCompact = #{const XTK_NAV_DISPLAY_COMPACT}
  toC NavDisplayModeExpanded = #{const XTK_NAV_DISPLAY_EXPANDED}

instance IsLabel "minimal" NavDisplayMode where
  fromLabel = NavDisplayModeMinimal

instance IsLabel "compact" NavDisplayMode where
  fromLabel = NavDisplayModeCompact

instance IsLabel "expanded" NavDisplayMode where
  fromLabel = NavDisplayModeExpanded

data NavKind
  = NavKindItem
  | NavKindHeader
  | NavKindSeparator
  | NavKindFooter
  | NavKindChild
  | NavKindFooterHeader
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavKind where
  toC NavKindItem = #{const XTK_NAV_ITEM}
  toC NavKindHeader = #{const XTK_NAV_HEADER}
  toC NavKindSeparator = #{const XTK_NAV_SEPARATOR}
  toC NavKindFooter = #{const XTK_NAV_FOOTER}
  toC NavKindChild = #{const XTK_NAV_CHILD}
  toC NavKindFooterHeader = #{const XTK_NAV_FOOTER_HEADER}

instance IsLabel "item" NavKind where
  fromLabel = NavKindItem

instance IsLabel "header" NavKind where
  fromLabel = NavKindHeader

instance IsLabel "separator" NavKind where
  fromLabel = NavKindSeparator

instance IsLabel "footer" NavKind where
  fromLabel = NavKindFooter

instance IsLabel "child" NavKind where
  fromLabel = NavKindChild

instance IsLabel "footerHeader" NavKind where
  fromLabel = NavKindFooterHeader

data NavPaneMode
  = NavPaneModeAuto
  | NavPaneModeLeft
  | NavPaneModeTop
  | NavPaneModeLeftCompact
  | NavPaneModeLeftMinimal
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavPaneMode where
  toC NavPaneModeAuto = #{const XTK_NAV_PANE_AUTO}
  toC NavPaneModeLeft = #{const XTK_NAV_PANE_LEFT}
  toC NavPaneModeTop = #{const XTK_NAV_PANE_TOP}
  toC NavPaneModeLeftCompact = #{const XTK_NAV_PANE_LEFT_COMPACT}
  toC NavPaneModeLeftMinimal = #{const XTK_NAV_PANE_LEFT_MINIMAL}

instance IsLabel "auto" NavPaneMode where
  fromLabel = NavPaneModeAuto

instance IsLabel "left" NavPaneMode where
  fromLabel = NavPaneModeLeft

instance IsLabel "top" NavPaneMode where
  fromLabel = NavPaneModeTop

instance IsLabel "leftCompact" NavPaneMode where
  fromLabel = NavPaneModeLeftCompact

instance IsLabel "leftMinimal" NavPaneMode where
  fromLabel = NavPaneModeLeftMinimal

data NavSlot
  = NavSlotContent
  | NavSlotHeader
  | NavSlotCustom
  | NavSlotFooter
  | NavSlotSearch
  | NavSlotPageHeader
  | NavSlotContentOverlay
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavSlot where
  toC NavSlotContent = #{const XTK_NAV_SLOT_CONTENT}
  toC NavSlotHeader = #{const XTK_NAV_SLOT_HEADER}
  toC NavSlotCustom = #{const XTK_NAV_SLOT_CUSTOM}
  toC NavSlotFooter = #{const XTK_NAV_SLOT_FOOTER}
  toC NavSlotSearch = #{const XTK_NAV_SLOT_SEARCH}
  toC NavSlotPageHeader = #{const XTK_NAV_SLOT_PAGE_HEADER}
  toC NavSlotContentOverlay = #{const XTK_NAV_SLOT_CONTENT_OVERLAY}

instance IsLabel "content" NavSlot where
  fromLabel = NavSlotContent

instance IsLabel "header" NavSlot where
  fromLabel = NavSlotHeader

instance IsLabel "custom" NavSlot where
  fromLabel = NavSlotCustom

instance IsLabel "footer" NavSlot where
  fromLabel = NavSlotFooter

instance IsLabel "search" NavSlot where
  fromLabel = NavSlotSearch

instance IsLabel "pageHeader" NavSlot where
  fromLabel = NavSlotPageHeader

instance IsLabel "contentOverlay" NavSlot where
  fromLabel = NavSlotContentOverlay

data NavTitleBar
  = NavTitleBarNone
  | NavTitleBarCompact
  | NavTitleBarTall
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavTitleBar where
  toC NavTitleBarNone = #{const XTK_NAV_TITLE_BAR_NONE}
  toC NavTitleBarCompact = #{const XTK_NAV_TITLE_BAR_COMPACT}
  toC NavTitleBarTall = #{const XTK_NAV_TITLE_BAR_TALL}

instance IsLabel "none" NavTitleBar where
  fromLabel = NavTitleBarNone

instance IsLabel "compact" NavTitleBar where
  fromLabel = NavTitleBarCompact

instance IsLabel "tall" NavTitleBar where
  fromLabel = NavTitleBarTall

data NavTransitionKind
  = NavTransitionKindEntrance
  | NavTransitionKindSlideRight
  | NavTransitionKindSlideLeft
  | NavTransitionKindSlideBottom
  | NavTransitionKindDrillIn
  | NavTransitionKindSuppress
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NavTransitionKind where
  toC NavTransitionKindEntrance = #{const XTK_NAV_TRANSITION_ENTRANCE}
  toC NavTransitionKindSlideRight = #{const XTK_NAV_TRANSITION_SLIDE_RIGHT}
  toC NavTransitionKindSlideLeft = #{const XTK_NAV_TRANSITION_SLIDE_LEFT}
  toC NavTransitionKindSlideBottom = #{const XTK_NAV_TRANSITION_SLIDE_BOTTOM}
  toC NavTransitionKindDrillIn = #{const XTK_NAV_TRANSITION_DRILL_IN}
  toC NavTransitionKindSuppress = #{const XTK_NAV_TRANSITION_SUPPRESS}

instance IsLabel "entrance" NavTransitionKind where
  fromLabel = NavTransitionKindEntrance

instance IsLabel "slideRight" NavTransitionKind where
  fromLabel = NavTransitionKindSlideRight

instance IsLabel "slideLeft" NavTransitionKind where
  fromLabel = NavTransitionKindSlideLeft

instance IsLabel "slideBottom" NavTransitionKind where
  fromLabel = NavTransitionKindSlideBottom

instance IsLabel "drillIn" NavTransitionKind where
  fromLabel = NavTransitionKindDrillIn

instance IsLabel "suppress" NavTransitionKind where
  fromLabel = NavTransitionKindSuppress

data NumberValidation
  = NumberValidationOverwrite
  | NumberValidationDisabled
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum NumberValidation where
  toC NumberValidationOverwrite = #{const XTK_NUMBER_VALIDATE_OVERWRITE}
  toC NumberValidationDisabled = #{const XTK_NUMBER_VALIDATE_DISABLED}

instance IsLabel "overwrite" NumberValidation where
  fromLabel = NumberValidationOverwrite

instance IsLabel "disabled" NumberValidation where
  fromLabel = NumberValidationDisabled

data OverflowButton
  = OverflowButtonAuto
  | OverflowButtonVisible
  | OverflowButtonCollapsed
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum OverflowButton where
  toC OverflowButtonAuto = #{const XTK_OVERFLOW_BUTTON_AUTO}
  toC OverflowButtonVisible = #{const XTK_OVERFLOW_BUTTON_VISIBLE}
  toC OverflowButtonCollapsed = #{const XTK_OVERFLOW_BUTTON_COLLAPSED}

instance IsLabel "auto" OverflowButton where
  fromLabel = OverflowButtonAuto

instance IsLabel "visible" OverflowButton where
  fromLabel = OverflowButtonVisible

instance IsLabel "collapsed" OverflowButton where
  fromLabel = OverflowButtonCollapsed

data PagerButtonVis
  = PagerButtonVisVisible
  | PagerButtonVisHiddenOnEdge
  | PagerButtonVisHidden
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum PagerButtonVis where
  toC PagerButtonVisVisible = #{const XTK_PAGER_BUTTON_VISIBLE}
  toC PagerButtonVisHiddenOnEdge = #{const XTK_PAGER_BUTTON_HIDDEN_ON_EDGE}
  toC PagerButtonVisHidden = #{const XTK_PAGER_BUTTON_HIDDEN}

instance IsLabel "visible" PagerButtonVis where
  fromLabel = PagerButtonVisVisible

instance IsLabel "hiddenOnEdge" PagerButtonVis where
  fromLabel = PagerButtonVisHiddenOnEdge

instance IsLabel "hidden" PagerButtonVis where
  fromLabel = PagerButtonVisHidden

data PagerDisplayMode
  = PagerDisplayModeAuto
  | PagerDisplayModeComboBox
  | PagerDisplayModeNumberBox
  | PagerDisplayModeButtonPanel
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum PagerDisplayMode where
  toC PagerDisplayModeAuto = #{const XTK_PAGER_DISPLAY_AUTO}
  toC PagerDisplayModeComboBox = #{const XTK_PAGER_DISPLAY_COMBO_BOX}
  toC PagerDisplayModeNumberBox = #{const XTK_PAGER_DISPLAY_NUMBER_BOX}
  toC PagerDisplayModeButtonPanel = #{const XTK_PAGER_DISPLAY_BUTTON_PANEL}

instance IsLabel "auto" PagerDisplayMode where
  fromLabel = PagerDisplayModeAuto

instance IsLabel "comboBox" PagerDisplayMode where
  fromLabel = PagerDisplayModeComboBox

instance IsLabel "numberBox" PagerDisplayMode where
  fromLabel = PagerDisplayModeNumberBox

instance IsLabel "buttonPanel" PagerDisplayMode where
  fromLabel = PagerDisplayModeButtonPanel

data PipsNavVis
  = PipsNavVisCollapsed
  | PipsNavVisVisible
  | PipsNavVisOnHover
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum PipsNavVis where
  toC PipsNavVisCollapsed = #{const XTK_PIPS_NAV_COLLAPSED}
  toC PipsNavVisVisible = #{const XTK_PIPS_NAV_VISIBLE}
  toC PipsNavVisOnHover = #{const XTK_PIPS_NAV_ON_HOVER}

instance IsLabel "collapsed" PipsNavVis where
  fromLabel = PipsNavVisCollapsed

instance IsLabel "visible" PipsNavVis where
  fromLabel = PipsNavVisVisible

instance IsLabel "onHover" PipsNavVis where
  fromLabel = PipsNavVisOnHover

data PipsWrap
  = PipsWrapNone
  | PipsWrapWrap
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum PipsWrap where
  toC PipsWrapNone = #{const XTK_PIPS_WRAP_NONE}
  toC PipsWrapWrap = #{const XTK_PIPS_WRAP_WRAP}

instance IsLabel "none" PipsWrap where
  fromLabel = PipsWrapNone

instance IsLabel "wrap" PipsWrap where
  fromLabel = PipsWrapWrap

data ProgressState
  = ProgressStateNormal
  | ProgressStatePaused
  | ProgressStateError
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ProgressState where
  toC ProgressStateNormal = #{const XTK_PROGRESS_NORMAL}
  toC ProgressStatePaused = #{const XTK_PROGRESS_PAUSED}
  toC ProgressStateError = #{const XTK_PROGRESS_ERROR}

instance IsLabel "normal" ProgressState where
  fromLabel = ProgressStateNormal

instance IsLabel "paused" ProgressState where
  fromLabel = ProgressStatePaused

instance IsLabel "error" ProgressState where
  fromLabel = ProgressStateError

data PullDirection
  = PullDirectionTopToBottom
  | PullDirectionLeftToRight
  | PullDirectionRightToLeft
  | PullDirectionBottomToTop
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum PullDirection where
  toC PullDirectionTopToBottom = #{const XTK_PULL_TOP_TO_BOTTOM}
  toC PullDirectionLeftToRight = #{const XTK_PULL_LEFT_TO_RIGHT}
  toC PullDirectionRightToLeft = #{const XTK_PULL_RIGHT_TO_LEFT}
  toC PullDirectionBottomToTop = #{const XTK_PULL_BOTTOM_TO_TOP}

instance IsLabel "topToBottom" PullDirection where
  fromLabel = PullDirectionTopToBottom

instance IsLabel "leftToRight" PullDirection where
  fromLabel = PullDirectionLeftToRight

instance IsLabel "rightToLeft" PullDirection where
  fromLabel = PullDirectionRightToLeft

instance IsLabel "bottomToTop" PullDirection where
  fromLabel = PullDirectionBottomToTop

data RevealMode
  = RevealModePeek
  | RevealModeHidden
  | RevealModeVisible
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum RevealMode where
  toC RevealModePeek = #{const XTK_REVEAL_PEEK}
  toC RevealModeHidden = #{const XTK_REVEAL_HIDDEN}
  toC RevealModeVisible = #{const XTK_REVEAL_VISIBLE}

instance IsLabel "peek" RevealMode where
  fromLabel = RevealModePeek

instance IsLabel "hidden" RevealMode where
  fromLabel = RevealModeHidden

instance IsLabel "visible" RevealMode where
  fromLabel = RevealModeVisible

data ScrollBarIndicator
  = ScrollBarIndicatorNone
  | ScrollBarIndicatorTouch
  | ScrollBarIndicatorMouse
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ScrollBarIndicator where
  toC ScrollBarIndicatorNone = #{const XTK_SCROLLBAR_INDICATOR_NONE}
  toC ScrollBarIndicatorTouch = #{const XTK_SCROLLBAR_INDICATOR_TOUCH}
  toC ScrollBarIndicatorMouse = #{const XTK_SCROLLBAR_INDICATOR_MOUSE}

instance IsLabel "none" ScrollBarIndicator where
  fromLabel = ScrollBarIndicatorNone

instance IsLabel "touch" ScrollBarIndicator where
  fromLabel = ScrollBarIndicatorTouch

instance IsLabel "mouse" ScrollBarIndicator where
  fromLabel = ScrollBarIndicatorMouse

data ScrollBarVis
  = ScrollBarVisAuto
  | ScrollBarVisVisible
  | ScrollBarVisHidden
  | ScrollBarVisDisabled
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ScrollBarVis where
  toC ScrollBarVisAuto = #{const XTK_SCROLLBAR_VIS_AUTO}
  toC ScrollBarVisVisible = #{const XTK_SCROLLBAR_VIS_VISIBLE}
  toC ScrollBarVisHidden = #{const XTK_SCROLLBAR_VIS_HIDDEN}
  toC ScrollBarVisDisabled = #{const XTK_SCROLLBAR_VIS_DISABLED}

instance IsLabel "auto" ScrollBarVis where
  fromLabel = ScrollBarVisAuto

instance IsLabel "visible" ScrollBarVis where
  fromLabel = ScrollBarVisVisible

instance IsLabel "hidden" ScrollBarVis where
  fromLabel = ScrollBarVisHidden

instance IsLabel "disabled" ScrollBarVis where
  fromLabel = ScrollBarVisDisabled

data ScrollMode
  = ScrollModeEnabled
  | ScrollModeDisabled
  | ScrollModeAuto
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ScrollMode where
  toC ScrollModeEnabled = #{const XTK_SCROLL_MODE_ENABLED}
  toC ScrollModeDisabled = #{const XTK_SCROLL_MODE_DISABLED}
  toC ScrollModeAuto = #{const XTK_SCROLL_MODE_AUTO}

instance IsLabel "enabled" ScrollMode where
  fromLabel = ScrollModeEnabled

instance IsLabel "disabled" ScrollMode where
  fromLabel = ScrollModeDisabled

instance IsLabel "auto" ScrollMode where
  fromLabel = ScrollModeAuto

data SegmentedStyle
  = SegmentedStyleDefault
  | SegmentedStylePivot
  | SegmentedStyleButton
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SegmentedStyle where
  toC SegmentedStyleDefault = #{const XTK_SEGMENTED_DEFAULT}
  toC SegmentedStylePivot = #{const XTK_SEGMENTED_PIVOT}
  toC SegmentedStyleButton = #{const XTK_SEGMENTED_BUTTON}

instance IsLabel "default" SegmentedStyle where
  fromLabel = SegmentedStyleDefault

instance IsLabel "pivot" SegmentedStyle where
  fromLabel = SegmentedStylePivot

instance IsLabel "button" SegmentedStyle where
  fromLabel = SegmentedStyleButton

data SettingsAlign
  = SettingsAlignRight
  | SettingsAlignLeft
  | SettingsAlignVertical
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SettingsAlign where
  toC SettingsAlignRight = #{const XTK_SETTINGS_ALIGN_RIGHT}
  toC SettingsAlignLeft = #{const XTK_SETTINGS_ALIGN_LEFT}
  toC SettingsAlignVertical = #{const XTK_SETTINGS_ALIGN_VERTICAL}

instance IsLabel "right" SettingsAlign where
  fromLabel = SettingsAlignRight

instance IsLabel "left" SettingsAlign where
  fromLabel = SettingsAlignLeft

instance IsLabel "vertical" SettingsAlign where
  fromLabel = SettingsAlignVertical

data SettingsSlot
  = SettingsSlotContent
  | SettingsSlotDescription
  | SettingsSlotHeaderContent
  | SettingsSlotItemsHeader
  | SettingsSlotItemsFooter
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SettingsSlot where
  toC SettingsSlotContent = #{const XTK_SETTINGS_SLOT_CONTENT}
  toC SettingsSlotDescription = #{const XTK_SETTINGS_SLOT_DESCRIPTION}
  toC SettingsSlotHeaderContent = #{const XTK_SETTINGS_SLOT_HEADER_CONTENT}
  toC SettingsSlotItemsHeader = #{const XTK_SETTINGS_SLOT_ITEMS_HEADER}
  toC SettingsSlotItemsFooter = #{const XTK_SETTINGS_SLOT_ITEMS_FOOTER}

instance IsLabel "content" SettingsSlot where
  fromLabel = SettingsSlotContent

instance IsLabel "description" SettingsSlot where
  fromLabel = SettingsSlotDescription

instance IsLabel "headerContent" SettingsSlot where
  fromLabel = SettingsSlotHeaderContent

instance IsLabel "itemsHeader" SettingsSlot where
  fromLabel = SettingsSlotItemsHeader

instance IsLabel "itemsFooter" SettingsSlot where
  fromLabel = SettingsSlotItemsFooter

data SliderSnap
  = SliderSnapStep
  | SliderSnapTicks
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SliderSnap where
  toC SliderSnapStep = #{const XTK_SLIDER_SNAP_STEP}
  toC SliderSnapTicks = #{const XTK_SLIDER_SNAP_TICKS}

instance IsLabel "step" SliderSnap where
  fromLabel = SliderSnapStep

instance IsLabel "ticks" SliderSnap where
  fromLabel = SliderSnapTicks

data SortDirection
  = SortDirectionNone
  | SortDirectionAscending
  | SortDirectionDescending
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SortDirection where
  toC SortDirectionNone = #{const XTK_SORT_NONE}
  toC SortDirectionAscending = #{const XTK_SORT_ASCENDING}
  toC SortDirectionDescending = #{const XTK_SORT_DESCENDING}

instance IsLabel "none" SortDirection where
  fromLabel = SortDirectionNone

instance IsLabel "ascending" SortDirection where
  fromLabel = SortDirectionAscending

instance IsLabel "descending" SortDirection where
  fromLabel = SortDirectionDescending

data Spectrum
  = SpectrumHueSaturation
  | SpectrumHueValue
  | SpectrumSaturationValue
  | SpectrumValueHue
  | SpectrumSaturationHue
  | SpectrumValueSaturation
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Spectrum where
  toC SpectrumHueSaturation = #{const XTK_SPECTRUM_HUE_SATURATION}
  toC SpectrumHueValue = #{const XTK_SPECTRUM_HUE_VALUE}
  toC SpectrumSaturationValue = #{const XTK_SPECTRUM_SATURATION_VALUE}
  toC SpectrumValueHue = #{const XTK_SPECTRUM_VALUE_HUE}
  toC SpectrumSaturationHue = #{const XTK_SPECTRUM_SATURATION_HUE}
  toC SpectrumValueSaturation = #{const XTK_SPECTRUM_VALUE_SATURATION}

instance IsLabel "hueSaturation" Spectrum where
  fromLabel = SpectrumHueSaturation

instance IsLabel "hueValue" Spectrum where
  fromLabel = SpectrumHueValue

instance IsLabel "saturationValue" Spectrum where
  fromLabel = SpectrumSaturationValue

instance IsLabel "valueHue" Spectrum where
  fromLabel = SpectrumValueHue

instance IsLabel "saturationHue" Spectrum where
  fromLabel = SpectrumSaturationHue

instance IsLabel "valueSaturation" Spectrum where
  fromLabel = SpectrumValueSaturation

data SpectrumShape
  = SpectrumShapeBox
  | SpectrumShapeRing
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SpectrumShape where
  toC SpectrumShapeBox = #{const XTK_SPECTRUM_BOX}
  toC SpectrumShapeRing = #{const XTK_SPECTRUM_RING}

instance IsLabel "box" SpectrumShape where
  fromLabel = SpectrumShapeBox

instance IsLabel "ring" SpectrumShape where
  fromLabel = SpectrumShapeRing

data SpinPlacement
  = SpinPlacementHidden
  | SpinPlacementCompact
  | SpinPlacementInline
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SpinPlacement where
  toC SpinPlacementHidden = #{const XTK_SPIN_HIDDEN}
  toC SpinPlacementCompact = #{const XTK_SPIN_COMPACT}
  toC SpinPlacementInline = #{const XTK_SPIN_INLINE}

instance IsLabel "hidden" SpinPlacement where
  fromLabel = SpinPlacementHidden

instance IsLabel "compact" SpinPlacement where
  fromLabel = SpinPlacementCompact

instance IsLabel "inline" SpinPlacement where
  fromLabel = SpinPlacementInline

data SplitViewDisplayMode
  = SplitViewDisplayModeInline
  | SplitViewDisplayModeCompactInline
  | SplitViewDisplayModeOverlay
  | SplitViewDisplayModeCompactOverlay
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SplitViewDisplayMode where
  toC SplitViewDisplayModeInline = #{const XTK_SPLITVIEW_INLINE}
  toC SplitViewDisplayModeCompactInline = #{const XTK_SPLITVIEW_COMPACT_INLINE}
  toC SplitViewDisplayModeOverlay = #{const XTK_SPLITVIEW_OVERLAY}
  toC SplitViewDisplayModeCompactOverlay = #{const XTK_SPLITVIEW_COMPACT_OVERLAY}

instance IsLabel "inline" SplitViewDisplayMode where
  fromLabel = SplitViewDisplayModeInline

instance IsLabel "compactInline" SplitViewDisplayMode where
  fromLabel = SplitViewDisplayModeCompactInline

instance IsLabel "overlay" SplitViewDisplayMode where
  fromLabel = SplitViewDisplayModeOverlay

instance IsLabel "compactOverlay" SplitViewDisplayMode where
  fromLabel = SplitViewDisplayModeCompactOverlay

data SplitViewPanePlacement
  = SplitViewPanePlacementLeft
  | SplitViewPanePlacementRight
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum SplitViewPanePlacement where
  toC SplitViewPanePlacementLeft = #{const XTK_SPLITVIEW_LEFT}
  toC SplitViewPanePlacementRight = #{const XTK_SPLITVIEW_RIGHT}

instance IsLabel "left" SplitViewPanePlacement where
  fromLabel = SplitViewPanePlacementLeft

instance IsLabel "right" SplitViewPanePlacement where
  fromLabel = SplitViewPanePlacementRight

data StackDirection
  = StackDirectionColumn
  | StackDirectionRow
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum StackDirection where
  toC StackDirectionColumn = #{const XTK_STACK_COLUMN}
  toC StackDirectionRow = #{const XTK_STACK_ROW}

instance IsLabel "column" StackDirection where
  fromLabel = StackDirectionColumn

instance IsLabel "row" StackDirection where
  fromLabel = StackDirectionRow

data Stretch
  = StretchNone
  | StretchFill
  | StretchUniform
  | StretchUniformToFill
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum Stretch where
  toC StretchNone = #{const XTK_STRETCH_NONE}
  toC StretchFill = #{const XTK_STRETCH_FILL}
  toC StretchUniform = #{const XTK_STRETCH_UNIFORM}
  toC StretchUniformToFill = #{const XTK_STRETCH_UNIFORM_TO_FILL}

instance IsLabel "none" Stretch where
  fromLabel = StretchNone

instance IsLabel "fill" Stretch where
  fromLabel = StretchFill

instance IsLabel "uniform" Stretch where
  fromLabel = StretchUniform

instance IsLabel "uniformToFill" Stretch where
  fromLabel = StretchUniformToFill

data TabCloseOverlay
  = TabCloseOverlayAuto
  | TabCloseOverlayOnHover
  | TabCloseOverlayAlways
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TabCloseOverlay where
  toC TabCloseOverlayAuto = #{const XTK_TAB_CLOSE_AUTO}
  toC TabCloseOverlayOnHover = #{const XTK_TAB_CLOSE_ON_HOVER}
  toC TabCloseOverlayAlways = #{const XTK_TAB_CLOSE_ALWAYS}

instance IsLabel "auto" TabCloseOverlay where
  fromLabel = TabCloseOverlayAuto

instance IsLabel "onHover" TabCloseOverlay where
  fromLabel = TabCloseOverlayOnHover

instance IsLabel "always" TabCloseOverlay where
  fromLabel = TabCloseOverlayAlways

data TabNav
  = TabNavLocal
  | TabNavCycle
  | TabNavOnce
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TabNav where
  toC TabNavLocal = #{const XTK_TAB_NAV_LOCAL}
  toC TabNavCycle = #{const XTK_TAB_NAV_CYCLE}
  toC TabNavOnce = #{const XTK_TAB_NAV_ONCE}

instance IsLabel "local" TabNav where
  fromLabel = TabNavLocal

instance IsLabel "cycle" TabNav where
  fromLabel = TabNavCycle

instance IsLabel "once" TabNav where
  fromLabel = TabNavOnce

data TabWidthMode
  = TabWidthModeEqual
  | TabWidthModeSizeToContent
  | TabWidthModeCompact
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TabWidthMode where
  toC TabWidthModeEqual = #{const XTK_TAB_WIDTH_EQUAL}
  toC TabWidthModeSizeToContent = #{const XTK_TAB_WIDTH_SIZE_TO_CONTENT}
  toC TabWidthModeCompact = #{const XTK_TAB_WIDTH_COMPACT}

instance IsLabel "equal" TabWidthMode where
  fromLabel = TabWidthModeEqual

instance IsLabel "sizeToContent" TabWidthMode where
  fromLabel = TabWidthModeSizeToContent

instance IsLabel "compact" TabWidthMode where
  fromLabel = TabWidthModeCompact

data TeachTipHeroPlacement
  = TeachTipHeroPlacementAuto
  | TeachTipHeroPlacementTop
  | TeachTipHeroPlacementBottom
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TeachTipHeroPlacement where
  toC TeachTipHeroPlacementAuto = #{const XTK_TIP_HERO_AUTO}
  toC TeachTipHeroPlacementTop = #{const XTK_TIP_HERO_TOP}
  toC TeachTipHeroPlacementBottom = #{const XTK_TIP_HERO_BOTTOM}

instance IsLabel "auto" TeachTipHeroPlacement where
  fromLabel = TeachTipHeroPlacementAuto

instance IsLabel "top" TeachTipHeroPlacement where
  fromLabel = TeachTipHeroPlacementTop

instance IsLabel "bottom" TeachTipHeroPlacement where
  fromLabel = TeachTipHeroPlacementBottom

data TeachingTipPlacement
  = TeachingTipPlacementAuto
  | TeachingTipPlacementTop
  | TeachingTipPlacementBottom
  | TeachingTipPlacementLeft
  | TeachingTipPlacementRight
  | TeachingTipPlacementTopRight
  | TeachingTipPlacementTopLeft
  | TeachingTipPlacementBottomRight
  | TeachingTipPlacementBottomLeft
  | TeachingTipPlacementLeftTop
  | TeachingTipPlacementLeftBottom
  | TeachingTipPlacementRightTop
  | TeachingTipPlacementRightBottom
  | TeachingTipPlacementCenter
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TeachingTipPlacement where
  toC TeachingTipPlacementAuto = #{const XTK_TIP_PLACE_AUTO}
  toC TeachingTipPlacementTop = #{const XTK_TIP_PLACE_TOP}
  toC TeachingTipPlacementBottom = #{const XTK_TIP_PLACE_BOTTOM}
  toC TeachingTipPlacementLeft = #{const XTK_TIP_PLACE_LEFT}
  toC TeachingTipPlacementRight = #{const XTK_TIP_PLACE_RIGHT}
  toC TeachingTipPlacementTopRight = #{const XTK_TIP_PLACE_TOP_RIGHT}
  toC TeachingTipPlacementTopLeft = #{const XTK_TIP_PLACE_TOP_LEFT}
  toC TeachingTipPlacementBottomRight = #{const XTK_TIP_PLACE_BOTTOM_RIGHT}
  toC TeachingTipPlacementBottomLeft = #{const XTK_TIP_PLACE_BOTTOM_LEFT}
  toC TeachingTipPlacementLeftTop = #{const XTK_TIP_PLACE_LEFT_TOP}
  toC TeachingTipPlacementLeftBottom = #{const XTK_TIP_PLACE_LEFT_BOTTOM}
  toC TeachingTipPlacementRightTop = #{const XTK_TIP_PLACE_RIGHT_TOP}
  toC TeachingTipPlacementRightBottom = #{const XTK_TIP_PLACE_RIGHT_BOTTOM}
  toC TeachingTipPlacementCenter = #{const XTK_TIP_PLACE_CENTER}

instance IsLabel "auto" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementAuto

instance IsLabel "top" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementTop

instance IsLabel "bottom" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementBottom

instance IsLabel "left" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementLeft

instance IsLabel "right" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementRight

instance IsLabel "topRight" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementTopRight

instance IsLabel "topLeft" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementTopLeft

instance IsLabel "bottomRight" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementBottomRight

instance IsLabel "bottomLeft" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementBottomLeft

instance IsLabel "leftTop" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementLeftTop

instance IsLabel "leftBottom" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementLeftBottom

instance IsLabel "rightTop" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementRightTop

instance IsLabel "rightBottom" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementRightBottom

instance IsLabel "center" TeachingTipPlacement where
  fromLabel = TeachingTipPlacementCenter

data TeachingTipTail
  = TeachingTipTailAuto
  | TeachingTipTailVisible
  | TeachingTipTailCollapsed
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TeachingTipTail where
  toC TeachingTipTailAuto = #{const XTK_TIP_TAIL_AUTO}
  toC TeachingTipTailVisible = #{const XTK_TIP_TAIL_VISIBLE}
  toC TeachingTipTailCollapsed = #{const XTK_TIP_TAIL_COLLAPSED}

instance IsLabel "auto" TeachingTipTail where
  fromLabel = TeachingTipTailAuto

instance IsLabel "visible" TeachingTipTail where
  fromLabel = TeachingTipTailVisible

instance IsLabel "collapsed" TeachingTipTail where
  fromLabel = TeachingTipTailCollapsed

data TextAlign
  = TextAlignLeft
  | TextAlignCenter
  | TextAlignRight
  | TextAlignJustify
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TextAlign where
  toC TextAlignLeft = #{const XTK_TEXT_LEFT}
  toC TextAlignCenter = #{const XTK_TEXT_CENTER}
  toC TextAlignRight = #{const XTK_TEXT_RIGHT}
  toC TextAlignJustify = #{const XTK_TEXT_JUSTIFY}

instance IsLabel "left" TextAlign where
  fromLabel = TextAlignLeft

instance IsLabel "center" TextAlign where
  fromLabel = TextAlignCenter

instance IsLabel "right" TextAlign where
  fromLabel = TextAlignRight

instance IsLabel "justify" TextAlign where
  fromLabel = TextAlignJustify

data TextTrim
  = TextTrimNone
  | TextTrimChar
  | TextTrimCharEllipsis
  | TextTrimWord
  | TextTrimWordEllipsis
  | TextTrimPathEllipsis
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TextTrim where
  toC TextTrimNone = #{const XTK_TRIM_NONE}
  toC TextTrimChar = #{const XTK_TRIM_CHAR}
  toC TextTrimCharEllipsis = #{const XTK_TRIM_CHAR_ELLIPSIS}
  toC TextTrimWord = #{const XTK_TRIM_WORD}
  toC TextTrimWordEllipsis = #{const XTK_TRIM_WORD_ELLIPSIS}
  toC TextTrimPathEllipsis = #{const XTK_TRIM_PATH_ELLIPSIS}

instance IsLabel "none" TextTrim where
  fromLabel = TextTrimNone

instance IsLabel "char" TextTrim where
  fromLabel = TextTrimChar

instance IsLabel "charEllipsis" TextTrim where
  fromLabel = TextTrimCharEllipsis

instance IsLabel "word" TextTrim where
  fromLabel = TextTrimWord

instance IsLabel "wordEllipsis" TextTrim where
  fromLabel = TextTrimWordEllipsis

instance IsLabel "pathEllipsis" TextTrim where
  fromLabel = TextTrimPathEllipsis

data ThemeTransitionKind
  = ThemeTransitionKindNone
  | ThemeTransitionKindEntrance
  | ThemeTransitionKindAddDelete
  | ThemeTransitionKindContent
  | ThemeTransitionKindReorder
  | ThemeTransitionKindPopup
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum ThemeTransitionKind where
  toC ThemeTransitionKindNone = #{const XTK_THEME_TRANSITION_NONE}
  toC ThemeTransitionKindEntrance = #{const XTK_THEME_TRANSITION_ENTRANCE}
  toC ThemeTransitionKindAddDelete = #{const XTK_THEME_TRANSITION_ADD_DELETE}
  toC ThemeTransitionKindContent = #{const XTK_THEME_TRANSITION_CONTENT}
  toC ThemeTransitionKindReorder = #{const XTK_THEME_TRANSITION_REORDER}
  toC ThemeTransitionKindPopup = #{const XTK_THEME_TRANSITION_POPUP}

instance IsLabel "none" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindNone

instance IsLabel "entrance" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindEntrance

instance IsLabel "addDelete" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindAddDelete

instance IsLabel "content" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindContent

instance IsLabel "reorder" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindReorder

instance IsLabel "popup" ThemeTransitionKind where
  fromLabel = ThemeTransitionKindPopup

data TickPlacement
  = TickPlacementInline
  | TickPlacementTopLeft
  | TickPlacementBottomRight
  | TickPlacementOutside
  | TickPlacementNone
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TickPlacement where
  toC TickPlacementInline = #{const XTK_TICK_INLINE}
  toC TickPlacementTopLeft = #{const XTK_TICK_TOP_LEFT}
  toC TickPlacementBottomRight = #{const XTK_TICK_BOTTOM_RIGHT}
  toC TickPlacementOutside = #{const XTK_TICK_OUTSIDE}
  toC TickPlacementNone = #{const XTK_TICK_NONE}

instance IsLabel "inline" TickPlacement where
  fromLabel = TickPlacementInline

instance IsLabel "topLeft" TickPlacement where
  fromLabel = TickPlacementTopLeft

instance IsLabel "bottomRight" TickPlacement where
  fromLabel = TickPlacementBottomRight

instance IsLabel "outside" TickPlacement where
  fromLabel = TickPlacementOutside

instance IsLabel "none" TickPlacement where
  fromLabel = TickPlacementNone

data TipSlot
  = TipSlotHero
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TipSlot where
  toC TipSlotHero = #{const XTK_TIP_SLOT_HERO}

instance IsLabel "hero" TipSlot where
  fromLabel = TipSlotHero

data TitleBarSlot
  = TitleBarSlotLeftHeader
  | TitleBarSlotContent
  | TitleBarSlotRightHeader
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TitleBarSlot where
  toC TitleBarSlotLeftHeader = #{const XTK_TITLE_BAR_SLOT_LEFT_HEADER}
  toC TitleBarSlotContent = #{const XTK_TITLE_BAR_SLOT_CONTENT}
  toC TitleBarSlotRightHeader = #{const XTK_TITLE_BAR_SLOT_RIGHT_HEADER}

instance IsLabel "leftHeader" TitleBarSlot where
  fromLabel = TitleBarSlotLeftHeader

instance IsLabel "content" TitleBarSlot where
  fromLabel = TitleBarSlotContent

instance IsLabel "rightHeader" TitleBarSlot where
  fromLabel = TitleBarSlotRightHeader

data TreeSelMode
  = TreeSelModeSingle
  | TreeSelModeNone
  | TreeSelModeMultiple
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum TreeSelMode where
  toC TreeSelModeSingle = #{const XTK_TREE_SELECT_SINGLE}
  toC TreeSelModeNone = #{const XTK_TREE_SELECT_NONE}
  toC TreeSelModeMultiple = #{const XTK_TREE_SELECT_MULTIPLE}

instance IsLabel "single" TreeSelMode where
  fromLabel = TreeSelModeSingle

instance IsLabel "none" TreeSelMode where
  fromLabel = TreeSelModeNone

instance IsLabel "multiple" TreeSelMode where
  fromLabel = TreeSelModeMultiple

data VerticalTipPlacement
  = VerticalTipPlacementRight
  | VerticalTipPlacementLeft
  | VerticalTipPlacementNone
  deriving (P.Eq, P.Ord, P.Show, P.Enum, P.Bounded)

instance XEnum VerticalTipPlacement where
  toC VerticalTipPlacementRight = #{const XTK_VTIP_RIGHT}
  toC VerticalTipPlacementLeft = #{const XTK_VTIP_LEFT}
  toC VerticalTipPlacementNone = #{const XTK_VTIP_NONE}

instance IsLabel "right" VerticalTipPlacement where
  fromLabel = VerticalTipPlacementRight

instance IsLabel "left" VerticalTipPlacement where
  fromLabel = VerticalTipPlacementLeft

instance IsLabel "none" VerticalTipPlacement where
  fromLabel = VerticalTipPlacementNone

data Container

data TextBlock

data Button

data Toggle

data Checkbox

data Radio

data Switch

data Slider

data Textbox

data Scroll

data Image

data Progress

data List

data Tab

data Card

data Divider

data Canvas

data Password

data Number

data Link

data Repeat

data Progressring

data Badge

data Tooltip

data Flyout

data Menufly

data Dropdown

data Split

data Combo

data Expander

data Exphead

data Expbody

data Infobar

data Dialog

data Dialogbody

data Menubar

data Menuitem

data Nav

data Navitem

data Tabs

data Tabitem

data Listitem

data Listbox

data Gridview

data Repeater

data Itemsview

data Flip

data Pips

data Suggest

data Togglesplit

data Radiogroup

data Rating

data Selector

data Selectoritem

data Breadcrumb

data Crumb

data Teachtip

data Tree

data Treeitem

data Refresh

data Avatar

data Pager

data Splitview

data Splitpane

data Splitbody

data Titlebar

data Scrollbar

data Looping

data Datepicker

data Timepicker

data Calendar

data Colorpicker

data Colheader

data Colitem

data Commandbar

data Appbarbutton

data Appbartoggle

data Appbarsep

data Appbarelement

data Groupheader

data Navslot

data Frame

data Fonticon

data Rectangle

data Ellipse

data Line

data Polyline

data Polygon

data Path

data Segmented

data Segitem

data Settingscard

data Settingsexpander

container :: [Attr Container msg] -> [El msg] -> El msg
container as ks = element #{const XTK_CTRL_CONTAINER} as ks

text :: T.Text -> [Attr TextBlock msg] -> El msg
text t as = element #{const XTK_CTRL_TEXT} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

button :: T.Text -> [Attr Button msg] -> El msg
button t as = element #{const XTK_CTRL_BUTTON} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

toggle :: T.Text -> [Attr Toggle msg] -> El msg
toggle t as = element #{const XTK_CTRL_TOGGLE} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

checkbox :: T.Text -> [Attr Checkbox msg] -> El msg
checkbox t as = element #{const XTK_CTRL_CHECKBOX} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

radio :: T.Text -> [Attr Radio msg] -> El msg
radio t as = element #{const XTK_CTRL_RADIO} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

toggleswitch :: [Attr Switch msg] -> El msg
toggleswitch as = element #{const XTK_CTRL_SWITCH} as []

slider :: [Attr Slider msg] -> El msg
slider as = element #{const XTK_CTRL_SLIDER} as []

textbox :: T.Text -> [Attr Textbox msg] -> El msg
textbox t as = element #{const XTK_CTRL_TEXTBOX} (prop #{const XTK_PROP_PLACEHOLDER} (VStr t) : as) []

scroll :: [Attr Scroll msg] -> [El msg] -> El msg
scroll as ks = element #{const XTK_CTRL_SCROLL} (prop #{const XTK_PROP_FILL} (VBool P.True) : prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum #{const XENT_FLEX_ALIGN_STRETCH}) : as) ks

image :: [Attr Image msg] -> El msg
image as = element #{const XTK_CTRL_IMAGE} as []

progress :: [Attr Progress msg] -> El msg
progress as = element #{const XTK_CTRL_PROGRESS} as []

list :: [Attr List msg] -> [El msg] -> El msg
list as ks = element #{const XTK_CTRL_LIST} as ks

tab :: [Attr Tab msg] -> El msg
tab as = element #{const XTK_CTRL_TAB} as []

card :: [Attr Card msg] -> [El msg] -> El msg
card as ks = element #{const XTK_CTRL_CARD} (prop #{const XTK_PROP_FILL} (VBool P.False) : as) ks

divider :: [Attr Divider msg] -> El msg
divider as = element #{const XTK_CTRL_DIVIDER} as []

canvas :: [Attr Canvas msg] -> [El msg] -> El msg
canvas as ks = element #{const XTK_CTRL_CANVAS} as ks

password :: T.Text -> [Attr Password msg] -> El msg
password t as = element #{const XTK_CTRL_PASSWORD} (prop #{const XTK_PROP_PLACEHOLDER} (VStr t) : as) []

number :: [Attr Number msg] -> El msg
number as = element #{const XTK_CTRL_NUMBER} as []

link :: T.Text -> [Attr Link msg] -> El msg
link t as = element #{const XTK_CTRL_LINK} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

repeat :: T.Text -> [Attr Repeat msg] -> El msg
repeat t as = element #{const XTK_CTRL_REPEAT} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

progressring :: [Attr Progressring msg] -> El msg
progressring as = element #{const XTK_CTRL_PROGRESSRING} as []

badge :: [Attr Badge msg] -> El msg
badge as = element #{const XTK_CTRL_BADGE} as []

tooltip :: [Attr Tooltip msg] -> [El msg] -> El msg
tooltip as ks = element #{const XTK_CTRL_TOOLTIP} as ks

flyout :: [Attr Flyout msg] -> [El msg] -> El msg
flyout as ks = element #{const XTK_CTRL_FLYOUT} as ks

menufly :: [Attr Menufly msg] -> [El msg] -> El msg
menufly as ks = element #{const XTK_CTRL_MENUFLY} as ks

dropdown :: T.Text -> [Attr Dropdown msg] -> [El msg] -> El msg
dropdown t as ks = element #{const XTK_CTRL_DROPDOWN} (prop #{const XTK_PROP_TEXT} (VStr t) : as) (case ks of { [] -> []; _ -> [element #{const XTK_CTRL_MENUFLY} [] ks] })

split :: T.Text -> [Attr Split msg] -> [El msg] -> El msg
split t as ks = element #{const XTK_CTRL_SPLIT} (prop #{const XTK_PROP_TEXT} (VStr t) : as) (case ks of { [] -> []; _ -> [element #{const XTK_CTRL_MENUFLY} [] ks] })

combo :: T.Text -> [Attr Combo msg] -> El msg
combo t as = element #{const XTK_CTRL_COMBO} (prop #{const XTK_PROP_PLACEHOLDER} (VStr t) : as) []

expander :: T.Text -> [Attr Expander msg] -> [El msg] -> El msg
expander t as ks = element #{const XTK_CTRL_EXPANDER} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

exphead :: [Attr Exphead msg] -> [El msg] -> El msg
exphead as ks = element #{const XTK_CTRL_EXPHEAD} as ks

expbody :: [Attr Expbody msg] -> [El msg] -> El msg
expbody as ks = element #{const XTK_CTRL_EXPBODY} as ks

infobar :: T.Text -> [Attr Infobar msg] -> [El msg] -> El msg
infobar t as ks = element #{const XTK_CTRL_INFOBAR} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

dialog :: T.Text -> [Attr Dialog msg] -> [El msg] -> El msg
dialog t as ks = element #{const XTK_CTRL_DIALOG} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

dialogbody :: [Attr Dialogbody msg] -> [El msg] -> El msg
dialogbody as ks = element #{const XTK_CTRL_DIALOGBODY} as ks

menubar :: [Attr Menubar msg] -> [El msg] -> El msg
menubar as ks = element #{const XTK_CTRL_MENUBAR} as ks

menuitem :: T.Text -> [Attr Menuitem msg] -> [El msg] -> El msg
menuitem t as ks = element #{const XTK_CTRL_MENUITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

nav :: [Attr Nav msg] -> [El msg] -> El msg
nav as ks = element #{const XTK_CTRL_NAV} as ks

navitem :: T.Text -> [Attr Navitem msg] -> [El msg] -> El msg
navitem t as ks = element #{const XTK_CTRL_NAVITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

tabs :: [Attr Tabs msg] -> [El msg] -> El msg
tabs as ks = element #{const XTK_CTRL_TABS} as ks

tabitem :: T.Text -> [Attr Tabitem msg] -> [El msg] -> El msg
tabitem t as ks = element #{const XTK_CTRL_TABITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

listitem :: [Attr Listitem msg] -> [El msg] -> El msg
listitem as ks = element #{const XTK_CTRL_LISTITEM} as ks

listbox :: [Attr Listbox msg] -> [El msg] -> El msg
listbox as ks = element #{const XTK_CTRL_LISTBOX} as ks

gridview :: [Attr Gridview msg] -> [El msg] -> El msg
gridview as ks = element #{const XTK_CTRL_GRIDVIEW} as ks

repeater :: [Attr Repeater msg] -> [El msg] -> El msg
repeater as ks = element #{const XTK_CTRL_REPEATER} as ks

itemsview :: [Attr Itemsview msg] -> [El msg] -> El msg
itemsview as ks = element #{const XTK_CTRL_ITEMSVIEW} as ks

flip :: [Attr Flip msg] -> [El msg] -> El msg
flip as ks = element #{const XTK_CTRL_FLIP} as ks

pips :: [Attr Pips msg] -> El msg
pips as = element #{const XTK_CTRL_PIPS} as []

suggest :: T.Text -> [Attr Suggest msg] -> El msg
suggest t as = element #{const XTK_CTRL_SUGGEST} (prop #{const XTK_PROP_PLACEHOLDER} (VStr t) : as) []

togglesplit :: T.Text -> [Attr Togglesplit msg] -> [El msg] -> El msg
togglesplit t as ks = element #{const XTK_CTRL_TOGGLESPLIT} (prop #{const XTK_PROP_TEXT} (VStr t) : as) (case ks of { [] -> []; _ -> [element #{const XTK_CTRL_MENUFLY} [] ks] })

radiogroup :: [Attr Radiogroup msg] -> [El msg] -> El msg
radiogroup as ks = element #{const XTK_CTRL_RADIOGROUP} as ks

rating :: [Attr Rating msg] -> El msg
rating as = element #{const XTK_CTRL_RATING} as []

selector :: [Attr Selector msg] -> [El msg] -> El msg
selector as ks = element #{const XTK_CTRL_SELECTOR} as ks

selectoritem :: T.Text -> [Attr Selectoritem msg] -> El msg
selectoritem t as = element #{const XTK_CTRL_SELECTORITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

breadcrumb :: [Attr Breadcrumb msg] -> [El msg] -> El msg
breadcrumb as ks = element #{const XTK_CTRL_BREADCRUMB} as ks

crumb :: T.Text -> [Attr Crumb msg] -> El msg
crumb t as = element #{const XTK_CTRL_CRUMB} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

teachtip :: T.Text -> [Attr Teachtip msg] -> [El msg] -> El msg
teachtip t as ks = element #{const XTK_CTRL_TEACHTIP} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

tree :: [Attr Tree msg] -> [El msg] -> El msg
tree as ks = element #{const XTK_CTRL_TREE} as ks

treeitem :: T.Text -> [Attr Treeitem msg] -> [El msg] -> El msg
treeitem t as ks = element #{const XTK_CTRL_TREEITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

refresh :: [Attr Refresh msg] -> [El msg] -> El msg
refresh as ks = element #{const XTK_CTRL_REFRESH} as ks

avatar :: [Attr Avatar msg] -> El msg
avatar as = element #{const XTK_CTRL_AVATAR} as []

pager :: [Attr Pager msg] -> El msg
pager as = element #{const XTK_CTRL_PAGER} as []

splitview :: [Attr Splitview msg] -> [El msg] -> El msg
splitview as ks = element #{const XTK_CTRL_SPLITVIEW} as ks

splitpane :: [Attr Splitpane msg] -> [El msg] -> El msg
splitpane as ks = element #{const XTK_CTRL_SPLITPANE} as ks

splitbody :: [Attr Splitbody msg] -> [El msg] -> El msg
splitbody as ks = element #{const XTK_CTRL_SPLITBODY} as ks

titlebar :: T.Text -> [Attr Titlebar msg] -> [El msg] -> El msg
titlebar t as ks = element #{const XTK_CTRL_TITLEBAR} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

scrollbar :: [Attr Scrollbar msg] -> El msg
scrollbar as = element #{const XTK_CTRL_SCROLLBAR} as []

looping :: [Attr Looping msg] -> El msg
looping as = element #{const XTK_CTRL_LOOPING} as []

datepicker :: [Attr Datepicker msg] -> El msg
datepicker as = element #{const XTK_CTRL_DATEPICKER} as []

timepicker :: [Attr Timepicker msg] -> El msg
timepicker as = element #{const XTK_CTRL_TIMEPICKER} as []

calendar :: [Attr Calendar msg] -> El msg
calendar as = element #{const XTK_CTRL_CALENDAR} as []

colorpicker :: [Attr Colorpicker msg] -> El msg
colorpicker as = element #{const XTK_CTRL_COLORPICKER} as []

colheader :: [Attr Colheader msg] -> [El msg] -> El msg
colheader as ks = element #{const XTK_CTRL_COLHEADER} as ks

colitem :: T.Text -> [Attr Colitem msg] -> El msg
colitem t as = element #{const XTK_CTRL_COLITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

commandbar :: [Attr Commandbar msg] -> [El msg] -> El msg
commandbar as ks = element #{const XTK_CTRL_COMMANDBAR} as ks

appbarbutton :: T.Text -> [Attr Appbarbutton msg] -> El msg
appbarbutton t as = element #{const XTK_CTRL_APPBARBUTTON} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

appbartoggle :: T.Text -> [Attr Appbartoggle msg] -> El msg
appbartoggle t as = element #{const XTK_CTRL_APPBARTOGGLE} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

appbarsep :: [Attr Appbarsep msg] -> El msg
appbarsep as = element #{const XTK_CTRL_APPBARSEP} as []

appbarelement :: [Attr Appbarelement msg] -> [El msg] -> El msg
appbarelement as ks = element #{const XTK_CTRL_APPBARELEMENT} as ks

groupheader :: [Attr Groupheader msg] -> El msg
groupheader as = element #{const XTK_CTRL_GROUPHEADER} as []

navslot :: [Attr Navslot msg] -> [El msg] -> El msg
navslot as ks = element #{const XTK_CTRL_NAVSLOT} as ks

frame :: [Attr Frame msg] -> [El msg] -> El msg
frame as ks = element #{const XTK_CTRL_FRAME} as ks

fonticon :: T.Text -> [Attr Fonticon msg] -> El msg
fonticon t as = element #{const XTK_CTRL_FONTICON} (prop #{const XTK_PROP_ICON} (VStr t) : as) []

rectangle :: [Attr Rectangle msg] -> El msg
rectangle as = element #{const XTK_CTRL_RECTANGLE} (prop #{const XTK_PROP_SHAPE_STRETCH} (VEnum #{const XTK_STRETCH_FILL}) : as) []

ellipse :: [Attr Ellipse msg] -> El msg
ellipse as = element #{const XTK_CTRL_ELLIPSE} (prop #{const XTK_PROP_SHAPE_STRETCH} (VEnum #{const XTK_STRETCH_FILL}) : as) []

line :: [Attr Line msg] -> El msg
line as = element #{const XTK_CTRL_LINE} as []

polyline :: [Attr Polyline msg] -> El msg
polyline as = element #{const XTK_CTRL_POLYLINE} as []

polygon :: [Attr Polygon msg] -> El msg
polygon as = element #{const XTK_CTRL_POLYGON} as []

path :: T.Text -> [Attr Path msg] -> El msg
path t as = element #{const XTK_CTRL_PATH} (prop #{const XTK_PROP_PATH_DATA} (VStr t) : as) []

segmented :: [Attr Segmented msg] -> [El msg] -> El msg
segmented as ks = element #{const XTK_CTRL_SEGMENTED} as ks

segitem :: T.Text -> [Attr Segitem msg] -> El msg
segitem t as = element #{const XTK_CTRL_SEGITEM} (prop #{const XTK_PROP_TEXT} (VStr t) : as) []

settingscard :: T.Text -> [Attr Settingscard msg] -> [El msg] -> El msg
settingscard t as ks = element #{const XTK_CTRL_SETTINGSCARD} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

settingsexpander :: T.Text -> [Attr Settingsexpander msg] -> [El msg] -> El msg
settingsexpander t as ks = element #{const XTK_CTRL_SETTINGSEXPANDER} (prop #{const XTK_PROP_TEXT} (VStr t) : as) ks

row :: [Attr Container msg] -> [El msg] -> El msg
row as ks = element #{const XTK_CTRL_CONTAINER} (prop #{const XTK_PROP_ORIENTATION} (VEnum #{const XTK_STACK_ROW}) : prop #{const XTK_PROP_FILL} (VBool P.False) : as) ks

column :: [Attr Container msg] -> [El msg] -> El msg
column as ks = element #{const XTK_CTRL_CONTAINER} (prop #{const XTK_PROP_ORIENTATION} (VEnum #{const XTK_STACK_COLUMN}) : prop #{const XTK_PROP_FILL} (VBool P.False) : as) ks

iconbutton :: [Attr Button msg] -> El msg
iconbutton as = element #{const XTK_CTRL_BUTTON} as []

icontoggle :: [Attr Toggle msg] -> El msg
icontoggle as = element #{const XTK_CTRL_TOGGLE} as []

iconappbarbutton :: [Attr Appbarbutton msg] -> El msg
iconappbarbutton as = element #{const XTK_CTRL_APPBARBUTTON} as []

iconappbartoggle :: [Attr Appbartoggle msg] -> El msg
iconappbartoggle as = element #{const XTK_CTRL_APPBARTOGGLE} as []

menusep :: El msg
menusep = element #{const XTK_CTRL_MENUITEM} [] []

colitemOf :: [Attr Colitem msg] -> [El msg] -> El msg
colitemOf = element #{const XTK_CTRL_COLITEM}

contextMenu :: [El msg] -> El msg -> El msg
contextMenu items el = withKids el [element #{const XTK_CTRL_MENUFLY} [] items]

popup :: El msg -> El msg -> El msg
popup content el = withKids el [content]

radiogroupOf :: P.Maybe T.Text -> [T.Text] -> [Attr Radiogroup msg] -> El msg
radiogroupOf header items as = element #{const XTK_CTRL_RADIOGROUP} as (hd header P.++ P.map one items)
  where
    hd P.Nothing = []
    hd (P.Just h) = [text h []]
    one t = radio t []
