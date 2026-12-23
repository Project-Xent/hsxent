{-# LANGUAGE CApiFFI #-}

module Xent.FFI where

#include "xtk/xtk_scene.h"
#include "xtk/xtk_catalog.h"
#include "fluxent/flux_theme.h"
#include "fluxent/flux_app.h"
#include "fluxent/flux_host.h"

import Data.Int (Int32, Int64)
import Data.Word (Word32, Word64, Word8)
import Foreign.C.String (CString, CWString)
import Foreign.C.Types (CBool (..), CDouble (..), CFloat (..), CInt (..))
import Foreign.Marshal.Array (peekArray)
import Foreign.Ptr (FunPtr, Ptr, nullPtr)
import Foreign.Storable (peekByteOff)

data FluxApp
data XtkHost
data XtkScene
data XtkTxn
data XtkPropPatch
data XtkBatchResult
data XtkEvent
data XentDlBuilder

type EventFn = Ptr () -> Ptr XtkEvent -> IO Word32
type FrameFn = Ptr () -> IO ()

refNone, refExisting, refLocal :: CInt
refNone = #{const XTK_REF_NONE}
refExisting = #{const XTK_REF_EXISTING}
refLocal = #{const XTK_REF_LOCAL}

valueBool, valueI32, valueF32, valueF64, valueEnum, valueColor, valueString, valueResource, valueBytes :: CInt
valueBytes = #{const XTK_VALUE_BYTES}
valueBool = #{const XTK_VALUE_BOOL}
valueI32 = #{const XTK_VALUE_I32}
valueF32 = #{const XTK_VALUE_F32}
valueF64 = #{const XTK_VALUE_F64}
valueEnum = #{const XTK_VALUE_ENUM}
valueColor = #{const XTK_VALUE_COLOR}
valueString = #{const XTK_VALUE_STRING}
valueResource = #{const XTK_VALUE_RESOURCE}

ctrlCalendar, ctrlTree, ctrlTreeItem, ctrlListItem, propWidth, propHeight, propEnabled, propTabStop, propTabIndex, propItemCount, propItemHeight, propRealizedFirst :: Word32
ctrlCalendar = #{const XTK_CTRL_CALENDAR}
ctrlTree = #{const XTK_CTRL_TREE}
ctrlTreeItem = #{const XTK_CTRL_TREEITEM}
ctrlListItem = #{const XTK_CTRL_LISTITEM}
propWidth = #{const XTK_PROP_WIDTH}
propHeight = #{const XTK_PROP_HEIGHT}
propEnabled = #{const XTK_PROP_ENABLED}
propTabStop = #{const XTK_PROP_TAB_STOP}
propTabIndex = #{const XTK_PROP_TAB_INDEX}
propItemCount = #{const XTK_PROP_ITEM_COUNT}
propItemHeight = #{const XTK_PROP_ITEM_HEIGHT}
propRealizedFirst = #{const XTK_PROP_REALIZED_FIRST}

ctrlGroupHeader, propGroups, propStyleBg, propStyleBorder, propStyleRadius, propStyleBorderW, propStyleOpacity :: Word32
ctrlGroupHeader = #{const XTK_CTRL_GROUPHEADER}
propGroups = #{const XTK_PROP_GROUPS}
propStyleBg = #{const XTK_PROP_STYLE_BG}
propStyleBorder = #{const XTK_PROP_STYLE_BORDER}
propStyleRadius = #{const XTK_PROP_STYLE_RADIUS}
propStyleBorderW = #{const XTK_PROP_STYLE_BORDER_W}
propStyleOpacity = #{const XTK_PROP_STYLE_OPACITY}

propStyleTx, propStyleTy, propStyleSx, propStyleSy, propStyleRotation :: Word32
propStyleTx = #{const XTK_PROP_STYLE_TX}
propStyleTy = #{const XTK_PROP_STYLE_TY}
propStyleSx = #{const XTK_PROP_STYLE_SX}
propStyleSy = #{const XTK_PROP_STYLE_SY}
propStyleRotation = #{const XTK_PROP_STYLE_ROTATION}

propMotionImplicit, propMotionEnterExit, propConnectedConfig, propConnectedKey, propConnectedCoord :: Word32
propMotionImplicit = #{const XTK_PROP_MOTION_IMPLICIT}
propMotionEnterExit = #{const XTK_PROP_MOTION_ENTER_EXIT}
propConnectedConfig = #{const XTK_PROP_CONNECTED_CONFIG}
propConnectedKey = #{const XTK_PROP_CONNECTED_KEY}
propConnectedCoord = #{const XTK_PROP_CONNECTED_COORD}

themeSystem, themeLight, themeDark :: CInt
themeSystem = #{const FLUX_THEME_SYSTEM}
themeLight = #{const FLUX_THEME_LIGHT}
themeDark = #{const FLUX_THEME_DARK}

backdropNone, backdropMica, backdropMicaAlt, backdropAcrylic :: CInt
backdropNone = #{const FLUX_BACKDROP_NONE}
backdropMica = #{const FLUX_BACKDROP_MICA}
backdropMicaAlt = #{const FLUX_BACKDROP_MICA_ALT}
backdropAcrylic = #{const FLUX_BACKDROP_ACRYLIC}

pixelBgra8, pixelRgba8, pixelBgra8Premul, pixelRgba8Premul :: CInt
pixelBgra8 = #{const FLUX_PIXEL_BGRA8}
pixelRgba8 = #{const FLUX_PIXEL_RGBA8}
pixelBgra8Premul = #{const FLUX_PIXEL_BGRA8_PREMUL}
pixelRgba8Premul = #{const FLUX_PIXEL_RGBA8_PREMUL}

eventRealize :: Word32
eventRealize = #{const XTK_EVENT_REALIZE}

causeUser :: Int32
causeUser = #{const XTK_EVENT_CAUSE_USER}

eventHandled, eventIntercepted, eventContinue :: Word32
eventHandled = #{const XTK_EVENT_HANDLED}
eventIntercepted = #{const XTK_EVENT_HANDLED | XTK_EVENT_PREVENT_DEFAULT | XTK_EVENT_STOP_PROPAGATION}
eventContinue = #{const XTK_EVENT_CONTINUE}

mirrorMax :: Int
mirrorMax = #{const XTK_MIRROR_MAX}

evId :: Ptr XtkEvent -> IO Word32
evId p = #{peek XtkEvent, id} p

evCause :: Ptr XtkEvent -> IO Int32
evCause p = #{peek XtkEvent, cause} p

evChange :: Ptr XtkEvent -> IO (Word64, Word64)
evChange p = (,) <$> #{peek XtkEvent, change.source} p <*> #{peek XtkEvent, change.revision} p

evBool :: Ptr XtkEvent -> IO Bool
evBool p = (/= (0 :: CBool)) <$> #{peek XtkEvent, payload.u.b} p

evI32 :: Ptr XtkEvent -> IO Int32
evI32 p = #{peek XtkEvent, payload.u.i32} p

evF32 :: Ptr XtkEvent -> IO Float
evF32 p = #{peek XtkEvent, payload.u.f32} p

evF64 :: Ptr XtkEvent -> IO Double
evF64 p = #{peek XtkEvent, payload.u.f64} p

evString :: Ptr XtkEvent -> IO (Ptr Word8, Word32)
evString p = (,) <$> #{peek XtkEvent, payload.u.string.data} p <*> #{peek XtkEvent, payload.u.string.len} p

evQuery :: Ptr XtkEvent -> IO (Ptr Word8, Word32, Int32)
evQuery p =
  (,,)
    <$> #{peek XtkEvent, payload.u.query.text} p
    <*> #{peek XtkEvent, payload.u.query.len} p
    <*> #{peek XtkEvent, payload.u.query.index} p

evRating :: Ptr XtkEvent -> IO (Double, Int32)
evRating p = (,) <$> #{peek XtkEvent, payload.u.rating.value} p <*> #{peek XtkEvent, payload.u.rating.count} p

evIndexBool :: Ptr XtkEvent -> IO (Int32, Bool)
evIndexBool p =
  (,) <$> #{peek XtkEvent, payload.u.index_bool.index} p
    <*> ((/= (0 :: CBool)) <$> #{peek XtkEvent, payload.u.index_bool.value} p)

evMove :: Ptr XtkEvent -> IO (Int32, Int32)
evMove p = (,) <$> #{peek XtkEvent, payload.u.move.from} p <*> #{peek XtkEvent, payload.u.move.to} p

evRange :: Ptr XtkEvent -> IO (Float, Float)
evRange p = (,) <$> #{peek XtkEvent, payload.u.range.start} p <*> #{peek XtkEvent, payload.u.range.end} p

evRanges :: Ptr XtkEvent -> IO ([(Int32, Int32)], Int32)
evRanges p = do
  ptr <- #{peek XtkEvent, payload.u.ranges.data} p :: IO (Ptr Word8)
  cnt <- #{peek XtkEvent, payload.u.ranges.count} p :: IO Word32
  lead <- #{peek XtkEvent, payload.u.ranges.lead} p :: IO Int32
  if ptr == nullPtr || cnt == 0
    then pure ([], lead)
    else do
      pairs <- mapM (\i -> (,) <$> peekByteOff ptr (i * #{size XtkSelRange}) <*> peekByteOff ptr (i * #{size XtkSelRange} + #{offset XtkSelRange, last})) [0 .. fromIntegral cnt - 1]
      pure (pairs, lead)

evWindow :: Ptr XtkEvent -> IO (Int32, Int32, Int32)
evWindow p =
  (,,)
    <$> #{peek XtkEvent, payload.u.window.first} p
    <*> #{peek XtkEvent, payload.u.window.last} p
    <*> #{peek XtkEvent, payload.u.window.lanes} p

evScroll :: Ptr XtkEvent -> IO (Float, Float, Float, Float)
evScroll p =
  (,,,)
    <$> #{peek XtkEvent, payload.u.scroll.x} p
    <*> #{peek XtkEvent, payload.u.scroll.y} p
    <*> #{peek XtkEvent, payload.u.scroll.max_x} p
    <*> #{peek XtkEvent, payload.u.scroll.max_y} p

evKey :: Ptr XtkEvent -> IO (Word32, Word32)
evKey p = (,) <$> #{peek XtkEvent, payload.u.key.code} p <*> #{peek XtkEvent, payload.u.key.mods} p



foreign import ccall unsafe "hsx_scene_new" sceneNew :: Ptr XtkHost -> IO (Ptr XtkScene)
foreign import ccall unsafe "hsx_scene_free" sceneFree :: Ptr XtkScene -> IO ()
foreign import ccall unsafe "xtk_scene_root" sceneRoot :: Ptr XtkScene -> IO Word64
foreign import ccall unsafe "hsx_txn_begin" txnBegin :: Ptr XtkScene -> IO (Ptr XtkTxn)
foreign import ccall safe "hsx_txn_commit" txnCommit :: Ptr XtkTxn -> Ptr Int32 -> IO (Ptr XtkBatchResult)
foreign import ccall unsafe "hsx_txn_abort" txnAbort :: Ptr XtkTxn -> IO ()
foreign import ccall unsafe "hsx_patches" patchesNew :: Word32 -> IO (Ptr XtkPropPatch)
foreign import ccall unsafe "free" patchesFree :: Ptr XtkPropPatch -> IO ()
foreign import ccall unsafe "hsx_patch"
  patchSet :: Ptr XtkPropPatch -> Word32 -> Word32 -> CInt -> Int64 -> CDouble -> Ptr Word8 -> Word32 -> IO ()
foreign import ccall unsafe "hsx_create"
  txnCreate :: Ptr XtkTxn -> Word32 -> CInt -> Word64 -> CInt -> Word64 -> Ptr XtkPropPatch -> Word32 -> IO Word32
foreign import ccall unsafe "hsx_set"
  txnSet :: Ptr XtkTxn -> Word64 -> Word32 -> CInt -> Int64 -> CDouble -> Ptr Word8 -> Word32 -> Word64 -> Word64 -> IO CBool
foreign import ccall unsafe "hsx_reset" txnReset :: Ptr XtkTxn -> Word64 -> Word32 -> Word32 -> CInt -> IO CBool
foreign import ccall unsafe "hsx_drop" txnDrop :: Ptr XtkTxn -> Word64 -> IO CBool
foreign import ccall unsafe "hsx_move" txnMove :: Ptr XtkTxn -> Word64 -> CInt -> Word64 -> CInt -> Word64 -> IO CBool
foreign import ccall unsafe "hsx_on"
  txnOn :: Ptr XtkTxn -> CInt -> Word64 -> Word32 -> FunPtr EventFn -> Ptr () -> IO Word32
foreign import ccall unsafe "xtk_txn_off" txnOff :: Ptr XtkTxn -> Word64 -> IO CBool
foreign import ccall unsafe "hsx_result_control" resultControl :: Ptr XtkBatchResult -> Word32 -> IO Word64
foreign import ccall unsafe "hsx_result_sub" resultSub :: Ptr XtkBatchResult -> Word32 -> IO Word64
foreign import ccall unsafe "xtk_batchresult_destroy" resultDestroy :: Ptr XtkBatchResult -> IO ()
foreign import ccall unsafe "xtk_catalog_mirrors" catalogMirrors :: Word32 -> Word32 -> Ptr Word32 -> IO Word32
foreign import ccall unsafe "xtk_catalog_tabstop" catalogTabstop :: Word32 -> CBool
foreign import ccall unsafe "hsx_app_create" appCreate :: CWString -> CInt -> CInt -> CInt -> CInt -> IO (Ptr FluxApp)
foreign import ccall unsafe "flux_app_attachhost" appAttachHost :: Ptr FluxApp -> IO (Ptr XtkHost)
foreign import ccall unsafe "flux_app_destroy" appDestroy :: Ptr FluxApp -> IO ()
foreign import ccall unsafe "flux_host_destroy" hostDestroy :: Ptr XtkHost -> IO ()
foreign import ccall unsafe "flux_app_redraw" appRedraw :: Ptr FluxApp -> IO ()
foreign import ccall unsafe "flux_app_onframe" appOnFrame :: Ptr FluxApp -> FunPtr FrameFn -> Ptr () -> IO ()
foreign import ccall safe "flux_app_run" appRun :: Ptr FluxApp -> IO CInt
foreign import ccall safe "flux_app_invoke" appInvoke :: Ptr FluxApp -> FunPtr FrameFn -> Ptr () -> IO CBool
foreign import ccall "wrapper" mkEventFn :: EventFn -> IO (FunPtr EventFn)
foreign import ccall "wrapper" mkFrameFn :: FrameFn -> IO (FunPtr FrameFn)
foreign import ccall unsafe "hsx_setitems" txnSetItems :: Ptr XtkTxn -> CInt -> Word64 -> Ptr CString -> CInt -> IO CBool
foreign import ccall unsafe "hsx_settabs"
  txnSetTabs :: Ptr XtkTxn -> CInt -> Word64 -> Ptr CString -> Ptr CString -> Ptr Word8 -> CInt -> IO CBool
foreign import ccall unsafe "hsx_setsegitems"
  txnSetSegItems :: Ptr XtkTxn -> CInt -> Word64 -> Ptr CString -> Ptr CString -> Ptr CString -> Ptr Word8 -> CInt -> IO CBool
foreign import ccall unsafe "hsx_setselitems"
  txnSetSelItems :: Ptr XtkTxn -> CInt -> Word64 -> Ptr CString -> Ptr CString -> Ptr Word8 -> CInt -> IO CBool
foreign import ccall unsafe "hsx_setnav"
  txnSetNav :: Ptr XtkTxn -> CInt -> Word64 -> Ptr Int32 -> Ptr CString -> Ptr CString -> Ptr CString -> CInt -> CInt -> CString -> IO CBool
foreign import ccall unsafe "flux_app_setfocus" appSetFocus :: Ptr FluxApp -> Word64 -> IO CBool
foreign import ccall unsafe "hsx_wake" appWake :: Ptr FluxApp -> IO CBool
foreign import ccall unsafe "hsx_settree"
  txnSetTree :: Ptr XtkTxn -> CInt -> Word64 -> CInt -> Ptr CString -> Ptr CString -> Ptr Word8 -> Ptr Int32 -> IO CBool
foreign import ccall unsafe "hsx_live_set" liveSet :: Ptr FluxApp -> IO ()
foreign import ccall unsafe "hsx_set_backdrop" setBackdropC :: CInt -> IO CBool
foreign import ccall unsafe "hsx_nav_transition" navTransitionC :: CInt -> CInt -> CInt -> CInt
foreign import ccall unsafe "flux_image_respath" imageRespath :: CString -> IO Word64
foreign import ccall unsafe "flux_image_respixels"
  imageResPixels :: Ptr Word8 -> Word32 -> Word32 -> Word32 -> CInt -> IO Word64
foreign import ccall unsafe "flux_image_resupdate"
  imageResUpdate :: Word64 -> Ptr Word8 -> Word32 -> Word32 -> Word32 -> CInt -> IO CBool
foreign import ccall unsafe "flux_image_resfree" imageResFree :: Word64 -> IO ()
foreign import ccall unsafe "flux_animations_enabled" animationsEnabledC :: IO CBool
foreign import ccall unsafe "flux_anim_override" animationsOverride :: CInt -> IO ()
foreign import ccall unsafe "flux_theme_systemdark" systemDarkC :: IO CBool

foreign import ccall unsafe "hsx_dl_begin" dlBegin :: IO (Ptr XentDlBuilder)
foreign import ccall unsafe "hsx_dl_abort" dlAbort :: Ptr XentDlBuilder -> IO ()
foreign import ccall unsafe "hsx_dl_fillrect" dlFillRect :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_strokerect" dlStrokeRect :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_fillrrect" dlFillRRect :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_strokerrect" dlStrokeRRect :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_fillrectgrad" dlFillRectGrad :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_fillellipse" dlFillEllipse :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_strokeellipse" dlStrokeEllipse :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> CFloat -> CInt -> IO ()
foreign import ccall unsafe "hsx_dl_strokeline" dlStrokeLine :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> CFloat -> CInt -> IO ()
foreign import ccall unsafe "hsx_dl_pathbegin" dlPathBegin :: Ptr XentDlBuilder -> IO Word32
foreign import ccall unsafe "hsx_dl_pathmove" dlPathMove :: Ptr XentDlBuilder -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_pathline" dlPathLine :: Ptr XentDlBuilder -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_pathquad" dlPathQuad :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_pathcubic" dlPathCubic :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_patharc" dlPathArc :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CBool -> CBool -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_pathclose" dlPathClose :: Ptr XentDlBuilder -> IO ()
foreign import ccall unsafe "hsx_dl_fillpath" dlFillPath :: Ptr XentDlBuilder -> Word32 -> CInt -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_fillpathgrad" dlFillPathGrad :: Ptr XentDlBuilder -> Word32 -> CInt -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_strokepath" dlStrokePath :: Ptr XentDlBuilder -> Word32 -> CFloat -> CFloat -> CFloat -> CInt -> CInt -> CInt -> CInt -> Ptr CFloat -> Word32 -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_strokepathgrad" dlStrokePathGrad :: Ptr XentDlBuilder -> Word32 -> CFloat -> CFloat -> CFloat -> CInt -> CInt -> CInt -> CInt -> Ptr CFloat -> Word32 -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> CFloat -> Word32 -> Word32 -> IO ()
foreign import ccall unsafe "hsx_dl_pushclip" dlPushClip :: Ptr XentDlBuilder -> CFloat -> CFloat -> CFloat -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_popclip" dlPopClip :: Ptr XentDlBuilder -> IO ()
foreign import ccall unsafe "hsx_dl_pushopacity" dlPushOpacity :: Ptr XentDlBuilder -> CFloat -> IO ()
foreign import ccall unsafe "hsx_dl_popopacity" dlPopOpacity :: Ptr XentDlBuilder -> IO ()
foreign import ccall unsafe "hsx_dl_finish" dlFinish :: Ptr XentDlBuilder -> Ptr Word32 -> IO (Ptr Word8)
foreign import ccall unsafe "hsx_dl_freebuf" dlFreeBuf :: Ptr Word8 -> IO ()
