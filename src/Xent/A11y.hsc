{-# LANGUAGE NoImplicitPrelude #-}

module Xent.A11y where

#include "xtk/xtk.h"

import qualified Prelude as P
import qualified Data.ByteString as B
import qualified Data.Text as T
import Xent.Controls
import Xent.Runtime (A11y, Value (..), XEnum (..), a11yField)

name :: T.Text -> A11y
name v = a11yField #{const XTK_PROP_A11Y_NAME} (VStr v)

id :: T.Text -> A11y
id v = a11yField #{const XTK_PROP_A11Y_ID} (VStr v)

help :: T.Text -> A11y
help v = a11yField #{const XTK_PROP_A11Y_HELP} (VStr v)

desc :: T.Text -> A11y
desc v = a11yField #{const XTK_PROP_A11Y_DESCRIPTION} (VStr v)

status :: T.Text -> A11y
status v = a11yField #{const XTK_PROP_A11Y_ITEM_STATUS} (VStr v)

item :: T.Text -> A11y
item v = a11yField #{const XTK_PROP_A11Y_ITEM_TYPE} (VStr v)

ctype :: T.Text -> A11y
ctype v = a11yField #{const XTK_PROP_A11Y_CONTROL_TYPE} (VStr v)

accel :: T.Text -> A11y
accel v = a11yField #{const XTK_PROP_A11Y_ACCELERATOR} (VStr v)

key :: T.Text -> A11y
key v = a11yField #{const XTK_PROP_A11Y_ACCESS_KEY} (VStr v)

landmark :: Landmark -> A11y
landmark v = a11yField #{const XTK_PROP_A11Y_LANDMARK} (VEnum (toC v))

landname :: T.Text -> A11y
landname v = a11yField #{const XTK_PROP_A11Y_LANDMARK_NAME} (VStr v)

live :: LiveSetting -> A11y
live v = a11yField #{const XTK_PROP_A11Y_LIVE} (VEnum (toC v))

heading :: HeadingLevel -> A11y
heading v = a11yField #{const XTK_PROP_A11Y_HEADING} (VEnum (toC v))

view :: AccessView -> A11y
view v = a11yField #{const XTK_PROP_A11Y_VIEW} (VEnum (toC v))

required :: P.Bool -> A11y
required v = a11yField #{const XTK_PROP_A11Y_REQUIRED} (VBool v)

valid :: P.Bool -> A11y
valid v = a11yField #{const XTK_PROP_A11Y_DATA_VALID} (VBool v)

peripheral :: P.Bool -> A11y
peripheral v = a11yField #{const XTK_PROP_A11Y_PERIPHERAL} (VBool v)

dialog :: P.Bool -> A11y
dialog v = a11yField #{const XTK_PROP_A11Y_DIALOG} (VBool v)

pos :: P.Int -> A11y
pos v = a11yField #{const XTK_PROP_A11Y_POSITION} (VI32 (P.fromIntegral v))

size :: P.Int -> A11y
size v = a11yField #{const XTK_PROP_A11Y_SIZE} (VI32 (P.fromIntegral v))

level :: P.Int -> A11y
level v = a11yField #{const XTK_PROP_A11Y_LEVEL} (VI32 (P.fromIntegral v))

culture :: P.Int -> A11y
culture v = a11yField #{const XTK_PROP_A11Y_CULTURE} (VI32 (P.fromIntegral v))

label :: T.Text -> A11y
label v = a11yField #{const XTK_PROP_A11Y_LABELED_BY} (VStr v)

described :: T.Text -> A11y
described v = a11yField #{const XTK_PROP_A11Y_DESCRIBED_BY} (VStr v)

flowsto :: T.Text -> A11y
flowsto v = a11yField #{const XTK_PROP_A11Y_FLOWS_TO} (VStr v)

flowsfrom :: T.Text -> A11y
flowsfrom v = a11yField #{const XTK_PROP_A11Y_FLOWS_FROM} (VStr v)

controls :: T.Text -> A11y
controls v = a11yField #{const XTK_PROP_A11Y_CONTROLLED} (VStr v)
