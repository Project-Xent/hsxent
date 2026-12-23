{-# LANGUAGE LambdaCase #-}

module Xent.Runtime
  ( Attr
  , El
  , XEnum (..)
  , Value (..)
  , Handler (..)
  , QueryEvent (..)
  , RatingEvent (..)
  , IndexBoolEvent (..)
  , RangeEvent (..)
  , SelRange (..)
  , selrangesHas
  , selrangesCount
  , RangesEvent (..)
  , LinearGrad (..)
  , linearGrad
  , PathCmd (..)
  , StrokeOpts (..)
  , defaultStroke
  , DlCmd (..)
  , encodeDl
  , encodeSelRanges
  , encodeGrad
  , encodeFloats
  , encodeDates
  , encodeDensities
  , encodePoints
  , MoveEvent (..)
  , DateRange (..)
  , ScrollPos (..)
  , Model (..)
  , TreeNode (..)
  , treeNode
  , TabPage (..)
  , tabPage
  , Segment (..)
  , segment
  , NavItem (..)
  , navItem
  , navItemC
  , NavBadge (..)
  , A11y
  , atEnd
  , element
  , prop
  , props
  , on
  , items_
  , groups_
  , Style (..)
  , noStyle
  , styled
  , MotionOpts (..)
  , noMotion
  , motion
  , connected
  , connectedCoord
  , PixelFormat (..)
  , imageSource
  , imagePixels
  , imagePixelsUpdate
  , imagePixelsFree
  , animationsEnabled
  , setAnimations
  , systemDark
  , setBackdrop
  , navTransition
  , model
  , navItems
  , navTitlebar
  , navTitle
  , a11yField
  , a11yAttr
  , key
  , keyText
  , focus
  , withKids
  , memo
  , static
  , region
  , Theme (..)
  , Backdrop (..)
  , Window (..)
  , defaultWindow
  , run
  , runIO
  , Session
  , sessionModel
  , runSession
  , invokeOn
  , invalidate
  , swapSession
  , drainSession
  , forceEl
  ) where

import Control.Concurrent (runInBoundThread)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, takeMVar)
import Control.Exception (SomeException, bracket, catch, finally, onException, throwIO)
import Control.Monad (foldM, forM, forM_, unless, when)
import Data.Bits (shiftL, shiftR, testBit, (.&.), (.|.))
import qualified Data.ByteString as B
import qualified Data.ByteString.Unsafe as BU
import Data.IORef
import Data.Int (Int32)
import qualified Data.IntMap.Strict as IM
import Data.List (foldl')
import qualified Data.Map.Strict as M
import Data.Maybe (fromMaybe, isJust, isNothing, maybeToList)
import qualified Data.Set as S
import qualified Data.Text as T
import qualified Data.Text.Encoding as TE
import Data.Word (Word32, Word64, Word8)
import GHC.Float (castFloatToWord32)
import Foreign.C.String (CString, withCString, withCWString)
import Foreign.C.Types (CDouble, CInt)
import Foreign.Marshal.Array (allocaArray, peekArray, withArrayLen)
import Foreign.Ptr (FunPtr, Ptr, castPtr, freeHaskellFunPtr, nullFunPtr, nullPtr)
import Foreign.StablePtr
import System.IO (hPutStrLn, stderr)
import System.IO.Unsafe (unsafePerformIO)
import Unsafe.Coerce (unsafeCoerce)
import Foreign.Marshal.Alloc (alloca)
import Foreign.Storable (peek)
import Xent.FFI

class XEnum a where
  toC :: a -> Word32

data Value
  = VBool !Bool
  | VI32 !Int32
  | VF32 !Float
  | VF64 !Double
  | VEnum !Word32
  | VColor !Word32
  | VStr !T.Text
  | VRes !Word64
  | VBytes !B.ByteString

same :: Value -> Value -> Bool
same (VBool a) (VBool b) = a == b
same (VI32 a) (VI32 b) = a == b
same (VF32 a) (VF32 b) = a == b || (isNaN a && isNaN b)
same (VF64 a) (VF64 b) = a == b || (isNaN a && isNaN b)
same (VEnum a) (VEnum b) = a == b
same (VColor a) (VColor b) = a == b
same (VStr a) (VStr b) = a == b
same (VRes a) (VRes b) = a == b
same (VBytes a) (VBytes b) = a == b
same _ _ = False

data QueryEvent = QueryEvent {queryText :: !T.Text, queryIndex :: !Int}
data RatingEvent = RatingEvent {ratingValue :: !Double, ratingCount :: !Int}
data IndexBoolEvent = IndexBoolEvent {indexOf :: !Int, indexValue :: !Bool}
data RangeEvent = RangeEvent {rangeStart :: !Float, rangeEnd :: !Float}

data SelRange = SelRange {srFirst :: !Int, srLast :: !Int}
  deriving (Eq, Show)

selrangesHas :: [SelRange] -> Int -> Bool
selrangesHas rs idx = any (\r -> idx >= srFirst r && idx <= srLast r) rs

selrangesCount :: [SelRange] -> Int
selrangesCount = sum . map (\r -> max 0 (srLast r - srFirst r + 1))

data RangesEvent = RangesEvent {rangesItems :: ![SelRange], rangesLead :: !Int}
  deriving (Eq, Show)

data LinearGrad = LinearGrad
  { lgX0 :: !Float
  , lgY0 :: !Float
  , lgX1 :: !Float
  , lgY1 :: !Float
  , lgS0 :: !Float
  , lgS1 :: !Float
  , lgC0 :: !Word32
  , lgC1 :: !Word32
  }
  deriving (Eq, Show)

linearGrad :: Float -> Float -> Float -> Float -> Word32 -> Word32 -> LinearGrad
linearGrad x0 y0 x1 y1 c0 c1 = LinearGrad x0 y0 x1 y1 0 1 c0 c1

data PathCmd
  = PMove !Float !Float
  | PLine !Float !Float
  | PQuad !Float !Float !Float !Float
  | PCubic !Float !Float !Float !Float !Float !Float
  | PArc !Float !Float !Float !Bool !Bool !Float !Float
  | PClose

data StrokeOpts = StrokeOpts
  { soWidth :: !Float
  , soMiterLimit :: !Float
  , soDashOffset :: !Float
  , soStartCap :: !Word32
  , soEndCap :: !Word32
  , soDashCap :: !Word32
  , soJoin :: !Word32
  , soDashes :: ![Float]
  }

defaultStroke :: StrokeOpts
defaultStroke = StrokeOpts 1 10 0 0 0 0 0 []

data DlCmd
  = DlFillRect !Float !Float !Float !Float !Word32
  | DlStrokeRect !Float !Float !Float !Float !Word32 !Float
  | DlFillRRect !Float !Float !Float !Float !Float !Float !Word32
  | DlStrokeRRect !Float !Float !Float !Float !Float !Float !Word32 !Float
  | DlFillRectGrad !Float !Float !Float !Float !LinearGrad
  | DlFillEllipse !Float !Float !Float !Float !Word32
  | DlStrokeEllipse !Float !Float !Float !Float !Word32 !Float !Word32
  | DlStrokeLine !Float !Float !Float !Float !Word32 !Float !Word32
  | DlFillPath ![PathCmd] !Word32 !Word32
  | DlFillPathGrad ![PathCmd] !Word32 !LinearGrad
  | DlStrokePath ![PathCmd] !StrokeOpts !Word32
  | DlStrokePathGrad ![PathCmd] !StrokeOpts !LinearGrad
  | DlClip !Float !Float !Float !Float ![DlCmd]
  | DlOpacity !Float ![DlCmd]

encodeSelRanges :: [SelRange] -> B.ByteString
encodeSelRanges rs = int32s (concatMap (\r -> [srFirst r, srLast r]) rs)

word32LE :: Word32 -> [Word8]
word32LE w = [fromIntegral ((w `shiftR` s) .&. 255) | s <- [0, 8, 16, 24]]

encodeFloats :: [Float] -> B.ByteString
encodeFloats = B.pack . concatMap (word32LE . castFloatToWord32)

encodeDates :: [Int] -> B.ByteString
encodeDates = int32s

densityColors :: Int
densityColors = 10

encodeDensities :: [(Int, [Word32])] -> B.ByteString
encodeDensities = B.pack . concatMap one
  where
    one (date, colors) =
      let used = take densityColors colors
       in concatMap word32LE (fromIntegral date : fromIntegral (length used) : used ++ replicate (densityColors - length used) 0)

encodePoints :: [(Float, Float)] -> B.ByteString
encodePoints = encodeFloats . concatMap (\(x, y) -> [x, y])

encodeGrad :: LinearGrad -> B.ByteString
encodeGrad g =
  B.pack $
    concatMap (word32LE . castFloatToWord32) [lgX0 g, lgY0 g, lgX1 g, lgY1 g, lgS0 g, lgS1 g]
      ++ rgba (lgC0 g)
      ++ rgba (lgC1 g)
  where
    rgba c = [fromIntegral ((c `shiftR` s) .&. 255) | s <- [24, 16, 8, 0]]

encodeDl :: [DlCmd] -> B.ByteString
encodeDl cmds = unsafePerformIO $ do
  b <- dlBegin
  if b == nullPtr
    then pure B.empty
    else
      onException
        ( do
            mapM_ (emitCmd b) cmds
            alloca $ \lenPtr -> do
              buf <- dlFinish b lenPtr
              if buf == nullPtr
                then pure B.empty
                else do
                  n <- peek lenPtr
                  bs <- B.packCStringLen (castPtr buf, fromIntegral n)
                  dlFreeBuf buf
                  pure bs
        )
        (dlAbort b)
  where
    emitPath b pcmds = do
      pid <- dlPathBegin b
      forM_ pcmds $ \case
        PMove x y -> dlPathMove b (realToFrac x) (realToFrac y)
        PLine x y -> dlPathLine b (realToFrac x) (realToFrac y)
        PQuad cx cy x y -> dlPathQuad b (realToFrac cx) (realToFrac cy) (realToFrac x) (realToFrac y)
        PCubic c1x c1y c2x c2y x y ->
          dlPathCubic b (realToFrac c1x) (realToFrac c1y) (realToFrac c2x) (realToFrac c2y) (realToFrac x) (realToFrac y)
        PArc rx ry rot la sw x y ->
          dlPathArc b (realToFrac rx) (realToFrac ry) (realToFrac rot) (fromIntegral (fromEnum la)) (fromIntegral (fromEnum sw)) (realToFrac x) (realToFrac y)
        PClose -> dlPathClose b
      pure pid
    emitCmd b = \case
      DlFillRect x y w h c -> dlFillRect b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) c
      DlStrokeRect x y w h c lw -> dlStrokeRect b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) c (realToFrac lw)
      DlFillRRect x y w h rx ry c -> dlFillRRect b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) (realToFrac rx) (realToFrac ry) c
      DlStrokeRRect x y w h rx ry c lw -> dlStrokeRRect b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) (realToFrac rx) (realToFrac ry) c (realToFrac lw)
      DlFillRectGrad x y w h g ->
        dlFillRectGrad b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) (realToFrac (lgX0 g)) (realToFrac (lgY0 g)) (realToFrac (lgX1 g)) (realToFrac (lgY1 g)) (realToFrac (lgS0 g)) (realToFrac (lgS1 g)) (lgC0 g) (lgC1 g)
      DlFillEllipse x y w h c -> dlFillEllipse b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) c
      DlStrokeEllipse x y w h c lw cap -> dlStrokeEllipse b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h) c (realToFrac lw) (fromIntegral cap)
      DlStrokeLine x0 y0 x1 y1 c lw cap -> dlStrokeLine b (realToFrac x0) (realToFrac y0) (realToFrac x1) (realToFrac y1) c (realToFrac lw) (fromIntegral cap)
      DlFillPath pcmds rule c -> emitPath b pcmds >>= \pid -> dlFillPath b pid (fromIntegral rule) c
      DlFillPathGrad pcmds rule g ->
        emitPath b pcmds >>= \pid ->
          dlFillPathGrad b pid (fromIntegral rule) (realToFrac (lgX0 g)) (realToFrac (lgY0 g)) (realToFrac (lgX1 g)) (realToFrac (lgY1 g)) (realToFrac (lgS0 g)) (realToFrac (lgS1 g)) (lgC0 g) (lgC1 g)
      DlStrokePath pcmds so c -> do
        pid <- emitPath b pcmds
        withArrayLen (map realToFrac (soDashes so)) $ \n dp ->
          dlStrokePath b pid (realToFrac (soWidth so)) (realToFrac (soMiterLimit so)) (realToFrac (soDashOffset so)) (fromIntegral (soStartCap so)) (fromIntegral (soEndCap so)) (fromIntegral (soDashCap so)) (fromIntegral (soJoin so)) dp (fromIntegral n) c
      DlStrokePathGrad pcmds so g -> do
        pid <- emitPath b pcmds
        withArrayLen (map realToFrac (soDashes so)) $ \n dp ->
          dlStrokePathGrad b pid (realToFrac (soWidth so)) (realToFrac (soMiterLimit so)) (realToFrac (soDashOffset so)) (fromIntegral (soStartCap so)) (fromIntegral (soEndCap so)) (fromIntegral (soDashCap so)) (fromIntegral (soJoin so)) dp (fromIntegral n) (realToFrac (lgX0 g)) (realToFrac (lgY0 g)) (realToFrac (lgX1 g)) (realToFrac (lgY1 g)) (realToFrac (lgS0 g)) (realToFrac (lgS1 g)) (lgC0 g) (lgC1 g)
      DlClip x y w h inner -> do
        dlPushClip b (realToFrac x) (realToFrac y) (realToFrac w) (realToFrac h)
        mapM_ (emitCmd b) inner
        dlPopClip b
      DlOpacity o inner -> do
        dlPushOpacity b (realToFrac o)
        mapM_ (emitCmd b) inner
        dlPopClip' b
    dlPopClip' = dlPopOpacity

data MoveEvent = MoveEvent {moveFrom :: !Int, moveTo :: !Int}
data DateRange = DateRange {dateFirst :: !Int, dateLast :: !Int}
data ScrollPos = ScrollPos {scrollX :: !Float, scrollY :: !Float, scrollMaxX :: !Float, scrollMaxY :: !Float}

atEnd :: ScrollPos -> Bool
atEnd s = scrollY s >= scrollMaxY s - 1

data Handler msg
  = HValue msg
  | HBool (Bool -> msg)
  | HI32 (Int -> msg)
  | HF32 (Float -> msg)
  | HF64 (Double -> msg)
  | HStr (T.Text -> msg)
  | HQuery (QueryEvent -> msg)
  | HRating (RatingEvent -> msg)
  | HIndexBool (IndexBoolEvent -> msg)
  | HRange (RangeEvent -> msg)
  | HRanges (RangesEvent -> msg)
  | HMove (MoveEvent -> msg)
  | HScroll (ScrollPos -> msg)
  | HDates (DateRange -> msg)
  | HKey (Word32 -> Word32 -> Maybe msg)
  deriving (Functor)

data Key = KeyInt !Int | KeyText !T.Text
  deriving (Eq, Ord)

data Model
  = MStrings [T.Text]
  | MTabs [TabPage]
  | MSegments [Segment]
  | MSelector [(Maybe T.Text, T.Text, Bool)]
  | MNav [NavItem Word32 Word32] !Int !(Maybe T.Text)
  | MTree [TreeNode]
  deriving (Eq)

data TreeNode = TreeNode
  { treeText :: T.Text
  , treeIcon :: Maybe T.Text
  , treeExpanded :: Bool
  , treeDisabled :: Bool
  , treeChecked :: Bool
  , treeUnrealized :: Bool
  , treeChildren :: [TreeNode]
  }
  deriving (Eq)

treeNode :: T.Text -> TreeNode
treeNode t = TreeNode t Nothing False False False False []

data TabPage = TabPage {tabText :: T.Text, tabIcon :: Maybe T.Text, tabClosable :: Bool}
  deriving (Eq)

tabPage :: T.Text -> TabPage
tabPage t = TabPage t Nothing True

data Segment = Segment {segmentText :: Maybe T.Text, segmentIcon :: Maybe T.Text, segmentTip :: Maybe T.Text, segmentDisabled :: Bool}
  deriving (Eq)

segment :: T.Text -> Segment
segment t = Segment (Just t) Nothing Nothing False

data NavBadge mode = NavBadge {badgeMode :: mode, badgeValue :: Int, badgeIcon :: Maybe T.Text}
  deriving (Eq)

data NavItem kind mode = NavItem
  { navKind :: kind
  , navIcon :: Maybe T.Text
  , navLabel :: Maybe T.Text
  , navExpanded :: Bool
  , navUnrealized :: Bool
  , navBadge :: Maybe (NavBadge mode)
  }
  deriving (Eq)

navItem :: kind -> T.Text -> NavItem kind mode
navItem kind label = NavItem kind Nothing (Just label) False False Nothing

navItemC :: (kind -> Word32) -> (mode -> Word32) -> NavItem kind mode -> NavItem Word32 Word32
navItemC kindC modeC i = i {navKind = kindC (navKind i), navBadge = fmap (\b -> b {badgeMode = modeC (badgeMode b)}) (navBadge i)}

data Memo = Memo !Int !(Maybe Int)

data Op msg
  = OpProp !Word32 !Value
  | OpOn !Word32 (Handler msg)
  | OpKey !Key
  | OpItems !Int (Int -> El msg)
  | OpGroups [Int] (Int -> El msg)
  | OpMany [Op msg]
  | OpModel (Maybe Model -> Model)
  | OpFocus !Int

newtype Attr c msg = Attr (Op msg)

newtype A11y = A11y (Word32, Value)

data El msg = El
  { elTy :: !Word32
  , elKey :: !(Maybe Key)
  , elProps :: [(Word32, Value)]
  , elHandlers :: [(Word32, Handler msg)]
  , elKids :: [El msg]
  , elItems :: Maybe (Int, Int -> El msg)
  , elGroups :: Maybe ([Int], Int -> El msg)
  , elModel :: Maybe Model
  , elFocus :: Maybe Int
  , elMemo :: Maybe (Memo, El msg)
  }

instance Functor El where
  fmap f e =
    e
      { elHandlers = [(i, fmap f h) | (i, h) <- elHandlers e]
      , elKids = map (fmap f) (elKids e)
      , elItems = fmap (\(n, g) -> (n, fmap f . g)) (elItems e)
      , elGroups = fmap (\(cs, g) -> (cs, fmap f . g)) (elGroups e)
      , elMemo = fmap (\(m, inner) -> (m, fmap f inner)) (elMemo e)
      }

blank :: Word32 -> [El msg] -> El msg
blank ty kids = El ty Nothing [] [] kids Nothing Nothing Nothing Nothing Nothing

upsert :: Eq k => k -> v -> [(k, v)] -> [(k, v)]
upsert k v xs = filter ((/= k) . fst) xs ++ [(k, v)]

applyOp :: El msg -> Op msg -> El msg
applyOp e (OpProp i v) = e {elProps = upsert i v (elProps e)}
applyOp e (OpOn i h) = e {elHandlers = upsert i h (elHandlers e)}
applyOp e (OpKey k) = e {elKey = Just k}
applyOp e (OpItems n f) =
  let base = e {elItems = Just (n, f)}
   in if elTy e == ctrlTree
        then base
        else base {elProps = upsert propItemCount (VI32 (fromIntegral (min n 2147483647))) (elProps base)}
applyOp e (OpGroups cs f) =
  let counts = map (max 0) cs
   in e {elGroups = Just (counts, f), elProps = upsert propGroups (VBytes (int32s counts)) (elProps e)}
applyOp e (OpMany ops) = foldl applyOp e ops
applyOp e (OpModel f) = e {elModel = Just (f (elModel e))}
applyOp e (OpFocus t) = e {elFocus = Just t}

element :: Word32 -> [Attr c msg] -> [El msg] -> El msg
element ty attrs kids = foldl (\e (Attr op) -> applyOp e op) (blank ty kids) attrs

prop :: Word32 -> Value -> Attr c msg
prop i v = Attr (OpProp i v)

props :: [(Word32, Value)] -> Attr c msg
props = Attr . OpMany . map (uncurry OpProp)

on :: Word32 -> Handler msg -> Attr c msg
on i h = Attr (OpOn i h)

items_ :: Int -> (Int -> El msg) -> Attr c msg
items_ n f = Attr (OpItems n f)

groups_ :: [Int] -> (Int -> El msg) -> Attr c msg
groups_ cs f = Attr (OpGroups cs f)

int32s :: [Int] -> B.ByteString
int32s = B.pack . concatMap word
  where
    word n = [fromIntegral ((n `shiftR` s) .&. 255) | s <- [0, 8, 16, 24]]

model :: Model -> Attr c msg
model m = Attr (OpModel (const m))

navParts :: Maybe Model -> ([NavItem Word32 Word32], Int, Maybe T.Text)
navParts (Just (MNav xs b t)) = (xs, b, t)
navParts _ = ([], 0, Nothing)

navItems :: [NavItem Word32 Word32] -> Attr c msg
navItems xs = Attr (OpModel (\m -> let (_, b, t) = navParts m in MNav xs b t))

navTitlebar :: Int -> Attr c msg
navTitlebar b = Attr (OpModel (\m -> let (xs, _, t) = navParts m in MNav xs b t))

navTitle :: T.Text -> Attr c msg
navTitle t = Attr (OpModel (\m -> let (xs, b, _) = navParts m in MNav xs b (Just t)))

a11yField :: Word32 -> Value -> A11y
a11yField i v = A11y (i, v)

a11yAttr :: [A11y] -> Attr c msg
a11yAttr fs = props [f | A11y f <- fs]

key :: Int -> Attr c msg
key = Attr . OpKey . KeyInt

keyText :: T.Text -> Attr c msg
keyText = Attr . OpKey . KeyText

focus :: Int -> Attr c msg
focus = Attr . OpFocus

withKids :: El msg -> [El msg] -> El msg
withKids e ks = e {elKids = elKids e ++ ks}

memo :: Int -> Int -> El msg -> El msg
memo k rev inner = (blank 0 []) {elMemo = Just (Memo k (Just rev), inner)}

static :: Int -> El msg -> El msg
static k = memo k 0

region :: Int -> El msg -> El msg
region k inner = (blank 0 []) {elMemo = Just (Memo k Nothing, inner)}

groupRow :: [Int] -> Int -> (Int, Int)
groupRow counts row = go 0 row 0 counts
  where
    go _ r item [] = (-1, r + item)
    go g r item (size : rest)
      | r == 0 = (g, -1)
      | r <= size = (g, item + r - 1)
      | otherwise = go (g + 1) (r - 1 - size) (item + size) rest

treeFlatCount :: [TreeNode] -> Int
treeFlatCount = sum . map one
  where
    one n = 1 + if treeExpanded n then treeFlatCount (treeChildren n) else 0

realize :: Maybe (Int32, Int32, Int32) -> El msg -> El msg
realize window e = case elItems e of
  Nothing -> e
  Just (itemCount, item) ->
    let isTree = elTy e == ctrlTree
        grouped = if isTree then Nothing else elGroups e
        total
          | isTree = case elModel e of
              Just (MTree roots) -> treeFlatCount roots
              _ -> 0
          | otherwise = maybe itemCount (sum . fst) grouped
        count = maybe total (\(cs, _) -> total + length cs) grouped
        num pid d = case lookup pid (elProps e) of
          Just (VF32 v) | v > 0 -> v
          _ -> d
        rows = ceiling (num propHeight 600 / num propItemHeight 40) + 3 :: Int
        (f0, l0, lanes) = maybe (0, rows, 1) (\(a, b, c) -> (fromIntegral a, fromIntegral b, max 1 (fromIntegral c))) window
        (firstRow, lastRow)
          | l0 >= count =
              let l = count - 1
                  f = max 0 (l - (l0 - f0))
               in (if isJust grouped then f else f - f `mod` lanes, l)
          | otherwise = (max 0 f0, l0)
        span' = max 1 (lastRow - firstRow + 1)
        rowTy = if isTree then ctrlTreeItem else ctrlListItem
        itemRow ri ii = (blank rowTy [item ii]) {elKey = Just (KeyInt (ri `mod` span'))}
        headerRow header g = (blank ctrlGroupHeader [header g]) {elKey = Just (KeyInt (2 ^ (62 :: Int) + g))}
        rowsFor Nothing = [itemRow i i | i <- [firstRow .. lastRow]]
        rowsFor (Just (cs, header)) =
          let lead = case groupRow cs firstRow of
                (g, at) | at >= 0 -> [headerRow header g]
                _ -> []
              one i = case groupRow cs i of
                (g, at) | at < 0 -> headerRow header g
                (_, at) -> itemRow i at
           in lead ++ map one [firstRow .. lastRow]
        counted = maybe id (\_ -> upsert propItemCount (VI32 (fromIntegral (min total 2147483647)))) grouped
     in if count <= 0
          then e {elProps = upsert propRealizedFirst (VI32 0) (elProps e)}
          else
            e
              { elProps = upsert propRealizedFirst (VI32 (fromIntegral firstRow)) (counted (elProps e))
              , elKids = elKids e ++ rowsFor grouped
              }

data NodeState msg = NodeState
  { nsHandlers :: IORef [(Word32, Handler msg)]
  , nsWindow :: IORef (Maybe (Int32, Int32, Int32))
  , nsEcho :: IORef (Word64, Word64)
  , nsUser :: IORef Word64
  , nsStale :: IORef Bool
  , nsOwner :: Maybe (NodeState msg)
  , nsTy :: !Word32
  }

data Sub = Sub {subEvent :: !Word32, subPending :: !Bool, subToken :: !Word32, subId :: !Word64}

data Node msg = Node
  { nCtrl :: !Word64
  , nLocal :: !(Maybe Word32)
  , nTy :: !Word32
  , nKey :: !(Maybe Key)
  , nProps :: [(Word32, Value)]
  , nSubs :: [Sub]
  , nKids :: [Node msg]
  , nState :: NodeState msg
  , nStable :: StablePtr (NodeState msg)
  , nMemo :: !(Maybe (Int, Int))
  , nModel :: !(Maybe Model)
  , nFocus :: !(Maybe Int)
  }

data Rt msg = Rt
  { rtQueue :: IORef [msg]
  , rtDirty :: IORef Bool
  , rtApp :: IORef (Ptr FluxApp)
  , rtEventFn :: IORef (FunPtr EventFn)
  }

data Ctx msg = Ctx
  { cRt :: Rt msg
  , cTxn :: Ptr XtkTxn
  , cGrave :: IORef [Node msg]
  , cFresh :: IORef Bool
  , cFocus :: IORef (Maybe Ref)
  , cRegions :: IM.IntMap Int
  , cOwner :: Maybe (NodeState msg)
  }

type Ref = (CInt, Word64)

target :: Node msg -> Ref
target n = maybe (refExisting, nCtrl n) (\l -> (refLocal, fromIntegral l)) (nLocal n)

wake :: Rt msg -> IO ()
wake rt = do
  app <- readIORef (rtApp rt)
  unless (app == nullPtr) (appRedraw app)

report :: SomeException -> IO ()
report e = hPutStrLn stderr ("hsxent: " ++ show e)

decode :: Handler msg -> Ptr XtkEvent -> IO msg
decode (HValue m) _ = pure m
decode (HBool f) ev = f <$> evBool ev
decode (HI32 f) ev = f . fromIntegral <$> evI32 ev
decode (HF32 f) ev = f <$> evF32 ev
decode (HF64 f) ev = f <$> evF64 ev
decode (HStr f) ev = f <$> (evString ev >>= uncurry text)
decode (HQuery f) ev = do
  (p, n, i) <- evQuery ev
  t <- text p n
  pure (f (QueryEvent t (fromIntegral i)))
decode (HRating f) ev = (\(v, c) -> f (RatingEvent v (fromIntegral c))) <$> evRating ev
decode (HIndexBool f) ev = (\(i, b) -> f (IndexBoolEvent (fromIntegral i) b)) <$> evIndexBool ev
decode (HRange f) ev = f . uncurry RangeEvent <$> evRange ev
decode (HRanges f) ev = (\(rs, l) -> f (RangesEvent [SelRange (fromIntegral a) (fromIntegral b) | (a, b) <- rs] (fromIntegral l))) <$> evRanges ev
decode (HMove f) ev = (\(a, b) -> f (MoveEvent (fromIntegral a) (fromIntegral b))) <$> evMove ev
decode (HScroll f) ev = (\(a, b, c, d) -> f (ScrollPos a b c d)) <$> evScroll ev
decode (HDates f) ev = (\(a, b, _) -> f (DateRange (fromIntegral a) (fromIntegral b))) <$> evWindow ev
decode (HKey _) _ = error "unreachable"

text :: Ptr Word8 -> Word32 -> IO T.Text
text p n
  | p == nullPtr || n == 0 = pure T.empty
  | otherwise = TE.decodeUtf8Lenient <$> BU.unsafePackCStringLen (castPtr p, fromIntegral n)

markStale :: NodeState msg -> IO ()
markStale st = writeIORef (nsStale st) True >> mapM_ markStale (nsOwner st)

trampoline :: Rt msg -> EventFn
trampoline rt arg ev = handle `catch` (\e -> report e >> pure eventContinue)
  where
    handle = do
      st <- deRefStablePtr (castPtrToStablePtr arg)
      eid <- evId ev
      if eid == eventRealize && nsTy st /= ctrlCalendar
        then do
          evWindow ev >>= writeIORef (nsWindow st) . Just
          markStale st
          writeIORef (rtDirty rt) True
          wake rt
          pure eventHandled
        else do
          change@(_, rev) <- evChange ev
          (_, old) <- readIORef (nsEcho st)
          when (rev > old) (writeIORef (nsEcho st) change)
          cause <- evCause ev
          when (cause == causeUser && eid < 64) (modifyIORef' (nsUser st) (.|. (1 `shiftL` fromIntegral eid)))
          handlers <- readIORef (nsHandlers st)
          case lookup eid handlers of
            Nothing -> pure eventContinue
            Just (HKey f) -> do
              (code, mods) <- evKey ev
              case f code mods of
                Nothing -> pure eventContinue
                Just msg -> do
                  modifyIORef' (rtQueue rt) (msg :)
                  wake rt
                  pure eventIntercepted
            Just h -> do
              msg <- decode h ev
              modifyIORef' (rtQueue rt) (msg :)
              wake rt
              pure eventHandled

withValue :: Value -> (CInt -> Int -> CDouble -> Ptr Word8 -> Word32 -> IO a) -> IO a
withValue (VStr t) k = BU.unsafeUseAsCStringLen (TE.encodeUtf8 t) (\(p, n) -> k valueString 0 0 (castPtr p) (fromIntegral n))
withValue (VBytes b) k = BU.unsafeUseAsCStringLen b (\(p, n) -> k valueBytes 0 0 (castPtr p) (fromIntegral n))
withValue v k = case v of
  VBool b -> k valueBool (fromEnum b) 0 nullPtr 0
  VI32 i -> k valueI32 (fromIntegral i) 0 nullPtr 0
  VF32 f -> k valueF32 0 (realToFrac f) nullPtr 0
  VF64 d -> k valueF64 0 (realToFrac d) nullPtr 0
  VEnum e -> k valueEnum (fromIntegral e) 0 nullPtr 0
  VColor c -> k valueColor (fromIntegral c) 0 nullPtr 0
  VRes r -> k valueResource (fromIntegral r) 0 nullPtr 0

withPatches :: [(Word32, Value)] -> (Ptr XtkPropPatch -> Word32 -> IO a) -> IO a
withPatches ps k = bracket (patchesNew count) patchesFree (\arr -> go arr 0 ps)
  where
    count = fromIntegral (length ps)
    go arr _ [] = k arr count
    go arr i ((pid, v) : rest) =
      withValue v (\kind iv dv sp sl -> patchSet arr i pid kind (fromIntegral iv) dv sp sl) >> go arr (i + 1) rest

withText :: Maybe T.Text -> (CString -> IO a) -> IO a
withText Nothing k = k nullPtr
withText (Just t) k = B.useAsCString (TE.encodeUtf8 t) k

withTexts :: [Maybe T.Text] -> (Ptr CString -> IO a) -> IO a
withTexts ts k = go ts []
  where
    go [] acc = withArrayLen (reverse acc) (\_ p -> k p)
    go (t : rest) acc = withText t (\c -> go rest (c : acc))

applyModel :: Ptr XtkTxn -> Ref -> Model -> IO ()
applyModel txn (kind, v) m = do
  ok <- case m of
    MStrings xs -> withTexts (map Just xs) (\p -> txnSetItems txn kind v p (count xs))
    MTabs xs ->
      withTexts (map tabIcon xs) $ \is ->
        withTexts (map (Just . tabText) xs) $ \ls ->
          withFlags (map (not . tabClosable) xs) $ \fs -> txnSetTabs txn kind v is ls fs (count xs)
    MSegments xs ->
      withTexts (map segmentText xs) $ \ts ->
        withTexts (map segmentIcon xs) $ \is ->
          withTexts (map segmentTip xs) $ \tips ->
            withFlags (map segmentDisabled xs) $ \ds -> txnSetSegItems txn kind v ts is tips ds (count xs)
    MSelector xs ->
      withTexts [Just t | (_, t, _) <- xs] $ \ts ->
        withTexts [i | (i, _, _) <- xs] $ \is ->
          withFlags [d | (_, _, d) <- xs] $ \ds -> txnSetSelItems txn kind v ts is ds (count xs)
    MNav xs b t ->
      withArrayLen (concatMap navFields xs) $ \_ fs ->
        withTexts (map navIcon xs) $ \is ->
          withTexts (map navLabel xs) $ \ls ->
            withTexts [navBadge x >>= badgeIcon | x <- xs] $ \bs ->
              withText t (txnSetNav txn kind v fs is ls bs (count xs) (fromIntegral b))
    MTree roots ->
      let flat = flattenTree 0 roots
       in withTexts [Just t | (t, _, _, _) <- flat] $ \ts ->
            withTexts [i | (_, i, _, _) <- flat] $ \is ->
              withArrayLen [f | (_, _, f, _) <- flat] $ \_ fs ->
                withArrayLen [fromIntegral d | (_, _, _, d) <- flat] $ \_ ds -> txnSetTree txn kind v (count flat) ts is fs ds
  when (ok == 0) (throwIO (userError "set items failed"))
  where
    count :: [a] -> CInt
    count = fromIntegral . length
    withFlags :: [Bool] -> (Ptr Word8 -> IO a) -> IO a
    withFlags fs k = withArrayLen (map (fromIntegral . fromEnum) fs) (\_ p -> k p)
    navFields i =
      [ fromIntegral (navKind i)
      , fromBits [navExpanded i, navUnrealized i, isJust (navBadge i)]
      , maybe 0 (fromIntegral . badgeMode) (navBadge i)
      , maybe 0 (fromIntegral . badgeValue) (navBadge i)
      ]
    fromBits bs = sum [2 ^ n | (n, True) <- zip [0 :: Int ..] bs]

flattenTree :: Int -> [TreeNode] -> [(T.Text, Maybe T.Text, Word8, Int)]
flattenTree depth = concatMap one
  where
    one n = (treeText n, treeIcon n, flags n, depth) : flattenTree (depth + 1) (treeChildren n)
    flags n = (if treeExpanded n then 1 else 0) .|. (if treeDisabled n then 2 else 0) .|. (if treeChecked n then 4 else 0) .|. (if treeUnrealized n then 8 else 0)

emptyModel :: Model -> Model
emptyModel (MStrings _) = MStrings []
emptyModel (MTabs _) = MTabs []
emptyModel (MSegments _) = MSegments []
emptyModel (MSelector _) = MSelector []
emptyModel (MNav {}) = MNav [] 0 Nothing
emptyModel (MTree _) = MTree []

setProp :: Ctx msg -> Word64 -> Word32 -> Value -> (Word64, Word64) -> IO ()
setProp ctx ctrl pid v (src, rev) = do
  ok <- withValue v (\kind iv dv sp sl -> txnSet (cTxn ctx) ctrl pid kind (fromIntegral iv) dv sp sl src rev)
  when (ok == 0) (throwIO (userError ("set property " ++ show pid ++ " failed")))

resetProp :: Ctx msg -> Node msg -> Word32 -> Value -> IO ()
resetProp ctx node pid old = do
  ok <- withValue old (\kind _ _ _ _ -> txnReset (cTxn ctx) (nCtrl node) (nTy node) pid kind)
  when (ok == 0) (throwIO (userError ("reset property " ++ show pid ++ " failed")))

subscribe :: Ctx msg -> Ref -> StablePtr (NodeState msg) -> Word32 -> IO Sub
subscribe ctx (kind, value) sp event = do
  fp <- readIORef (rtEventFn (cRt ctx))
  token <- txnOn (cTxn ctx) kind value event fp (castStablePtrToPtr sp)
  writeIORef (cFresh ctx) True
  when (token == maxBound) (throwIO (userError ("subscribe event " ++ show event ++ " failed")))
  pure (Sub event True token 0)

wanted :: El msg -> [Word32]
wanted e = map fst (elHandlers e) ++ [eventRealize | isJust (elItems e)]

within :: Ctx msg -> Maybe (Int, Int) -> NodeState msg -> Ctx msg
within ctx m st = if isJust m then ctx {cOwner = Just st} else ctx

create :: Ctx msg -> Maybe (Int, Int) -> El msg -> Ref -> Ref -> IO (Node msg)
create ctx memoKey el (pk, pv) (bk, bv) = do
  let e = realize Nothing el
  local <- withPatches (elProps e) (txnCreate (cTxn ctx) (elTy e) pk pv bk bv)
  writeIORef (cFresh ctx) True
  when (local == maxBound) (throwIO (userError ("create control type " ++ show (elTy e) ++ " failed")))
  st <-
    NodeState <$> newIORef (elHandlers e) <*> newIORef Nothing <*> newIORef (0, 0) <*> newIORef 0 <*> newIORef False
      <*> pure (cOwner ctx)
      <*> pure (elTy e)
  sp <- newStablePtr st
  let me = (refLocal, fromIntegral local)
  mapM_ (applyModel (cTxn ctx) me) (elModel e)
  when (isJust (elFocus e)) (writeIORef (cFocus ctx) (Just me))
  subs <- mapM (subscribe ctx me sp) (wanted e)
  kids <- mapM (\k -> fst <$> place (within ctx memoKey st) Nothing k me (refNone, 0)) (elKids e)
  pure (Node 0 (Just local) (elTy e) (elKey e) (elProps e) subs kids st sp memoKey (elModel e) (elFocus e))

forced :: Node msg -> IO (S.Set Word32)
forced node = do
  mask <- atomicModifyIORef' (nsUser (nState node)) (\m -> (0, m))
  fmap S.unions . forM (filter (testBit mask) [1 .. 63]) $ \event ->
    allocaArray mirrorMax $ \out -> do
      n <- catalogMirrors (nTy node) (fromIntegral event) out
      S.fromList <$> peekArray (fromIntegral n) out

diffProps :: Ctx msg -> Node msg -> El msg -> IO ()
diffProps ctx node e = do
  echo <- readIORef (nsEcho (nState node))
  force <- forced node
  forM_ (elProps e) $ \(pid, v) ->
    case lookup pid (nProps node) of
      Just old | same old v && not (S.member pid force) -> pure ()
      _ -> setProp ctx (nCtrl node) pid v echo
  forM_ (nProps node) $ \(pid, old) ->
    unless (isJust (lookup pid (elProps e))) (resetProp ctx node pid old)

diffModel :: Ctx msg -> Node msg -> El msg -> IO ()
diffModel ctx node e = unless (elModel e == nModel node) $ do
  let me = (refExisting, nCtrl node)
  case (elModel e, nModel node) of
    (Just m, _) -> applyModel (cTxn ctx) me m
    (Nothing, Just old) -> applyModel (cTxn ctx) me (emptyModel old)
    _ -> pure ()

update :: Ctx msg -> Maybe (Int, Int) -> Node msg -> El msg -> IO (Node msg)
update ctx memoKey node el = do
  let st = nState node
  window <- readIORef (nsWindow st)
  let e = realize window el
  when (isJust memoKey) (writeIORef (nsStale st) False)
  diffProps ctx node e
  diffModel ctx node e
  when (isJust (elFocus e) && elFocus e /= nFocus node) (writeIORef (cFocus ctx) (Just (refExisting, nCtrl node)))
  writeIORef (nsHandlers st) (elHandlers e)
  let want = wanted e
  forM_ (nSubs node) $ \s ->
    when (subEvent s `notElem` want && not (subPending s)) (() <$ txnOff (cTxn ctx) (subId s))
  let kept = filter ((`elem` want) . subEvent) (nSubs node)
  added <- mapM (subscribe ctx (refExisting, nCtrl node) (nStable node)) (filter (`notElem` map subEvent kept) want)
  kids <- reconcileKids (within ctx memoKey st) (nKids node) (elKids e) (nCtrl node)
  pure node {nKey = elKey e, nProps = elProps e, nSubs = kept ++ added, nKids = kids, nMemo = memoKey, nModel = elModel e, nFocus = elFocus e}

data Slot = SMemo !Int | SKey !Key !Word32
  deriving (Eq, Ord)

assign :: IM.IntMap (Node msg) -> [El msg] -> [Maybe Int]
assign old new = go new keyed unkeyed
  where
    keyed = M.fromList ([(SMemo k, i) | (i, n) <- IM.toList old, Just (k, _) <- [nMemo n]]
      ++ [(SKey k (nTy n), i) | (i, n) <- IM.toList old, isNothing (nMemo n), Just k <- [nKey n]])
    unkeyed = [i | (i, n) <- IM.toList old, isNothing (nMemo n), isNothing (nKey n)]
    taking s ks = M.updateLookupWithKey (\_ _ -> Nothing) s ks
    go [] _ _ = []
    go (e : es) ks free = case (elMemo e, elKey e) of
      (Just (Memo k _, _), _) -> let (hit, ks') = taking (SMemo k) ks in hit : go es ks' free
      (_, Just k) -> let (hit, ks') = taking (SKey k (elTy e)) ks in hit : go es ks' free
      _ -> case free of
        (i : rest) -> (if fmap nTy (IM.lookup i old) == Just (elTy e) then Just i else Nothing) : go es ks rest
        [] -> Nothing : go es ks []

unwrap :: El msg -> El msg
unwrap e = maybe e (unwrap . snd) (elMemo e)

adopt :: Ctx msg -> Maybe (Int, Int) -> Maybe (Node msg) -> El msg -> Ref -> Ref -> IO (Node msg, Bool)
adopt ctx memoKey prev e parent next = case prev of
  Just n | nTy n == elTy e -> (\n' -> (n', True)) <$> update ctx memoKey n e
  _ -> (\n' -> (n', False)) <$> create ctx memoKey e parent next

place :: Ctx msg -> Maybe (Node msg) -> El msg -> Ref -> Ref -> IO (Node msg, Bool)
place ctx prev e parent next = case elMemo e of
  Nothing -> adopt ctx Nothing prev e parent next
  Just (Memo k r, inner) -> do
    let memoKey = (k, fromMaybe (IM.findWithDefault 0 k (cRegions ctx)) r)
    fresh <- case prev of
      Just n | nMemo n == Just memoKey -> not <$> readIORef (nsStale (nState n))
      _ -> pure False
    case prev of
      Just n | fresh -> pure (n, True)
      _ -> adopt ctx (Just memoKey) prev (unwrap inner) parent next

reconcileKids :: Ctx msg -> [Node msg] -> [El msg] -> Word64 -> IO [Node msg]
reconcileKids ctx oldList new parentCtrl = do
  let slots = assign old new
      stay = stays slots
  (_, out, used) <- foldM (step stay) ((refNone, 0), [], S.empty) (reverse (zip3 [0 ..] new slots))
  forM_ (IM.toList old) $ \(i, n) -> unless (S.member i used) $ do
    _ <- txnDrop (cTxn ctx) (nCtrl n)
    modifyIORef' (cGrave ctx) (n :)
  pure out
  where
    old = IM.fromList (zip [0 ..] oldList)
    parentRef = (refExisting, parentCtrl)
    step stay ((nk, nv), acc, used) (ni, e, slot) = do
      (n, reused) <- place ctx (slot >>= (`IM.lookup` old)) e parentRef (nk, nv)
      let used' = maybe used (\i -> if reused then S.insert i used else used) slot
      when (reused && not (S.member ni stay)) $ do
        let (ck, cv) = target n
        () <$ txnMove (cTxn ctx) parentCtrl ck cv nk nv
      pure (target n, n : acc, used')

stays :: [Maybe Int] -> S.Set Int
stays slots = walk (snd <$> M.lookupMax tails)
  where
    (tails, prev) = foldl' step (M.empty, IM.empty) [(i, oi) | (i, Just oi) <- zip [0 ..] slots]
    step (t, p) (i, oi) =
      let p' = maybe p (\(_, j) -> IM.insert i j p) (M.lookupLT oi t)
          t' = M.insert oi i (maybe t (\(k, _) -> M.delete k t) (M.lookupGE oi t))
       in (t', p')
    walk Nothing = S.empty
    walk (Just i) = S.insert i (walk (IM.lookup i prev))

resolve :: Ptr XtkBatchResult -> Node msg -> IO (Node msg)
resolve res n = do
  ctrl <- maybe (pure (nCtrl n)) (resultControl res) (nLocal n)
  subs <- forM (nSubs n) $ \s ->
    if subPending s then (\i -> s {subPending = False, subId = i}) <$> resultSub res (subToken s) else pure s
  kids <- mapM (resolve res) (nKids n)
  pure n {nCtrl = ctrl, nLocal = Nothing, nSubs = subs, nKids = kids}

release :: Node msg -> IO ()
release n = mapM_ release (nKids n) >> freeStablePtr (nStable n)

data Theme = ThemeSystem | ThemeLight | ThemeDark
  deriving (Eq, Show)

data Backdrop = BackdropNone | BackdropMica | BackdropMicaAlt | BackdropAcrylic
  deriving (Eq, Show)

data Window = Window {title :: String, width :: Int, height :: Int, theme :: Theme, backdrop :: Backdrop}

defaultWindow :: Window
defaultWindow = Window "hsxent" 960 640 ThemeSystem BackdropMica

data Session model msg = Session
  { sRt :: Rt msg
  , sScene :: Ptr XtkScene
  , sRoot :: Word64
  , sModel :: IORef model
  , sTree :: IORef (Maybe (Node msg))
  , sUpdate :: IORef (msg -> model -> (model, IO ()))
  , sView :: IORef (model -> El msg)
  , sInvoked :: IORef [FunPtr FrameFn]
  , sRegions :: IORef (IM.IntMap Int)
  }

run :: Window -> model -> (msg -> model -> model) -> (model -> El msg) -> IO ()
run w model0 upd view = runSession w model0 upd view (\_ -> pure ())

-- | Like 'run', but an update can also return an effect, which runs on the window thread after the model changes.
runIO :: Window -> model -> (msg -> model -> (model, IO ())) -> (model -> El msg) -> IO ()
runIO w model0 upd view = runSessionIO w model0 upd view (\_ -> pure ())

pureUpdate :: (msg -> model -> model) -> msg -> model -> (model, IO ())
pureUpdate upd m s = (upd m s, pure ())

runSession :: Window -> model -> (msg -> model -> model) -> (model -> El msg) -> (Session model msg -> IO ()) -> IO ()
runSession w model0 upd = runSessionIO w model0 (pureUpdate upd)

runSessionIO :: Window -> model -> (msg -> model -> (model, IO ())) -> (model -> El msg) -> (Session model msg -> IO ()) -> IO ()
runSessionIO w model0 upd view ready = runInBoundThread . withCWString (title w) $ \t -> do
  let mode = case theme w of
        ThemeSystem -> themeSystem
        ThemeLight -> themeLight
        ThemeDark -> themeDark
      bd = case backdrop w of
        BackdropNone -> backdropNone
        BackdropMica -> backdropMica
        BackdropMicaAlt -> backdropMicaAlt
        BackdropAcrylic -> backdropAcrylic
  app <- appCreate t (fromIntegral (width w)) (fromIntegral (height w)) mode bd
  unless (app == nullPtr) $ do
    host <- appAttachHost app
    if host == nullPtr then appDestroy app else session app host
  where
    session app host = do
      scene <- sceneNew host
      root <- sceneRoot scene
      rt <- Rt <$> newIORef [] <*> newIORef True <*> newIORef app <*> newIORef nullFunPtr
      eventFp <- mkEventFn (trampoline rt)
      writeIORef (rtEventFn rt) eventFp
      s <-
        Session rt scene root <$> newIORef model0 <*> newIORef Nothing <*> newIORef upd <*> newIORef view <*> newIORef []
          <*> newIORef IM.empty
      frameFp <- mkFrameFn (\_ -> frame s `catch` report)
      appOnFrame app frameFp nullPtr
      appRedraw app
      ready s
      liveSet app
      _ <- appRun app
      liveSet nullPtr
      appOnFrame app nullFunPtr nullPtr
      writeIORef (rtApp rt) nullPtr
      hostDestroy host
      appDestroy app
      sceneFree scene
      readIORef (sTree s) >>= mapM_ release
      readIORef (sInvoked s) >>= mapM_ freeHaskellFunPtr

sessionModel :: Session model msg -> IORef model
sessionModel = sModel

drainSession :: Session model msg -> IO Bool
drainSession s = do
  msgs <- atomicModifyIORef' (rtQueue (sRt s)) (\q -> ([], reverse q))
  upd <- readIORef (sUpdate s)
  model0 <- readIORef (sModel s)
  let step (m, effects) msg = let (m', effect) = upd msg m in (m', effects ++ [effect])
      (model1, effects) = foldl step (model0, []) msgs
  writeIORef (sModel s) $! model1
  mapM_ (\effect -> effect `catch` report) effects
  pure (not (null msgs))

focusAfter :: Rt msg -> Ptr XtkBatchResult -> Maybe Ref -> IO ()
focusAfter _ _ Nothing = pure ()
focusAfter rt res (Just (kind, v)) = do
  ctrl <- if kind == refLocal then resultControl res (fromIntegral v) else pure v
  app <- readIORef (rtApp rt)
  unless (app == nullPtr) (() <$ appSetFocus app ctrl)

frame :: Session model msg -> IO ()
frame s = do
  drained <- drainSession s
  let rt = sRt s
  dirty <- readIORef (rtDirty rt)
  tree <- readIORef (sTree s)
  unless (not drained && not dirty && isJust tree) $ do
    writeIORef (rtDirty rt) False
    view <- readIORef (sView s)
    top <- view <$> readIORef (sModel s)
    regions <- readIORef (sRegions s)
    txn <- txnBegin (sScene s)
    when (txn == nullPtr) (throwIO (userError "begin transaction failed"))
    grave <- newIORef []
    fresh <- newIORef False
    focusRef <- newIORef Nothing
    let ctx = Ctx rt txn grave fresh focusRef regions Nothing
    nodes <- reconcileKids ctx (maybeToList tree) [top] (sRoot s) `onException` (txnAbort txn >> writeIORef (rtDirty rt) True)
    allocaArray 3 $ \diag -> do
      res <- txnCommit txn diag
      when (res == nullPtr) $ do
        d <- peekArray 3 diag
        throwIO (userError ("commit failed: stage/error/op " ++ show d))
      f <- readIORef fresh
      node <- case nodes of
        (n : _) | f -> resolve res n
        (n : _) -> pure n
        [] -> throwIO (userError "view produced no root")
      readIORef focusRef >>= focusAfter rt res
      resultDestroy res
      writeIORef (sTree s) (Just node)
    readIORef grave >>= mapM_ release

invokeOn :: Session model msg -> IO () -> IO Bool
invokeOn s act = do
  app <- readIORef (rtApp (sRt s))
  if app == nullPtr
    then pure False
    else do
      done <- newEmptyMVar
      fp <- mkFrameFn (\_ -> (act `catch` report) `finally` putMVar done ())
      old <- atomicModifyIORef' (sInvoked s) (\fs -> ([fp], fs))
      mapM_ freeHaskellFunPtr old
      ok <- appInvoke app fp nullPtr
      if ok == 0 then pure False else True <$ takeMVar done

invalidate :: Session model msg -> Int -> IO Bool
invalidate s k = do
  atomicModifyIORef' (sRegions s) (\m -> (IM.insertWith (+) k 1 m, ()))
  atomicWriteIORef (rtDirty (sRt s)) True
  app <- readIORef (rtApp (sRt s))
  if app == nullPtr then pure False else (/= 0) <$> appWake app

-- The tree is kept: its handlers are cleared and refilled by the immediate frame, so no event can reach a
-- handler of the old message type.
swapSession :: Session model msg -> model' -> (msg' -> model' -> model') -> (model' -> El msg') -> IO (Session model' msg')
swapSession s model' upd view = do
  let s' = unsafeCoerce s
  readIORef (sTree s) >>= mapM_ clearHandlers
  writeIORef (sModel s') model'
  writeIORef (sUpdate s') (pureUpdate upd)
  writeIORef (sView s') view
  writeIORef (rtDirty (sRt s')) True
  frame s'
  wake (sRt s')
  pure s'
  where
    clearHandlers n = do
      writeIORef (nsHandlers (nState n)) []
      writeIORef (nsStale (nState n)) True
      mapM_ clearHandlers (nKids n)

forceEl :: El msg -> ()
forceEl e =
  elTy e `seq` elKey e `seq` spine prop' (elProps e) `seq` spine (\(i, h) -> i `seq` h `seq` ()) (elHandlers e)
    `seq` spine forceEl (elKids e) `seq` maybe () (\(n, _) -> n `seq` ()) (elItems e)
    `seq` maybe () (\(_, inner) -> forceEl inner) (elMemo e)
  where
    spine f = foldr (\x acc -> f x `seq` acc) ()
    prop' (i, VStr t) = i `seq` T.length t `seq` ()
    prop' (i, v) = i `seq` v `seq` ()

data Style = Style
  { styleBg :: Maybe Word32
  , styleBorder :: Maybe Word32
  , styleRadius :: Maybe Float
  , styleBorderWidth :: Maybe Float
  , styleOpacity :: Maybe Float
  , styleTx :: Maybe Float
  , styleTy :: Maybe Float
  , styleSx :: Maybe Float
  , styleSy :: Maybe Float
  , styleRotation :: Maybe Float
  }

noStyle :: Style
noStyle = Style Nothing Nothing Nothing Nothing Nothing Nothing Nothing Nothing Nothing Nothing

styled :: Style -> El msg -> El msg
styled s e = foldl (\acc (pid, v) -> acc {elProps = upsert pid v (elProps acc)}) e present
  where
    colors = [(propStyleBg, VColor <$> styleBg s), (propStyleBorder, VColor <$> styleBorder s)]
    floats =
      [ (propStyleRadius, styleRadius s)
      , (propStyleBorderW, styleBorderWidth s)
      , (propStyleOpacity, styleOpacity s)
      , (propStyleTx, styleTx s)
      , (propStyleTy, styleTy s)
      , (propStyleSx, styleSx s)
      , (propStyleSy, styleSy s)
      , (propStyleRotation, styleRotation s)
      ]
    present = [(pid, v) | (pid, Just v) <- colors] ++ [(pid, VF32 v) | (pid, Just v) <- floats]

data MotionOpts = MotionOpts
  { motionMask :: Word32
  , motionOpacityDur :: Float
  , motionTransformDur :: Float
  , motionBrushDur :: Float
  , motionEnterExit :: Maybe Word32
  }

noMotion :: MotionOpts
noMotion = MotionOpts 0 0 0 0 Nothing

word32le :: Word32 -> [Word8]
word32le n = [fromIntegral ((n `shiftR` s) .&. 255) | s <- [0, 8, 16, 24]]

floatBits :: Float -> Word32
floatBits f = castFloatToWord32 f

motion :: MotionOpts -> El msg -> El msg
motion m e =
  let wire = B.pack (concatMap word32le [motionMask m, floatBits (motionOpacityDur m), floatBits (motionTransformDur m), floatBits (motionBrushDur m)])
      withWire = e {elProps = upsert propMotionImplicit (VBytes wire) (elProps e)}
   in maybe withWire (\k -> withWire {elProps = upsert propMotionEnterExit (VEnum k) (elProps withWire)}) (motionEnterExit m)

connected :: XEnum k => T.Text -> k -> El msg -> El msg
connected name kind e =
  let wire = B.pack (concatMap word32le [toC kind, 1, floatBits 0, floatBits 0, floatBits 0])
   in e {elProps = upsert propConnectedKey (VStr name) (upsert propConnectedConfig (VBytes wire) (elProps e))}

connectedCoord :: T.Text -> El msg -> El msg
connectedCoord name e = e {elProps = upsert propConnectedCoord (VStr name) (elProps e)}

data PixelFormat
  = PixelBgra8
  | PixelRgba8
  | PixelBgra8Premul
  | PixelRgba8Premul
  deriving (Eq, Ord, Show, Enum, Bounded)

toPixelFormat :: PixelFormat -> CInt
toPixelFormat PixelBgra8 = pixelBgra8
toPixelFormat PixelRgba8 = pixelRgba8
toPixelFormat PixelBgra8Premul = pixelBgra8Premul
toPixelFormat PixelRgba8Premul = pixelRgba8Premul

validPixels :: B.ByteString -> Word32 -> Word32 -> Word32 -> Bool
validPixels bs w h stride
  | w == 0 || h == 0 = False
  | otherwise =
      let row = toInteger w * 4
          s = if stride == 0 then row else toInteger stride
          need = (toInteger h - 1) * s + row
       in s >= row && toInteger (B.length bs) >= need

imageSource :: FilePath -> IO Word64
imageSource path = withCString path imageRespath

imagePixels :: B.ByteString -> Word32 -> Word32 -> Word32 -> PixelFormat -> IO Word64
imagePixels bs w h stride fmt
  | not (validPixels bs w h stride) = pure 0
  | otherwise = BU.unsafeUseAsCString bs $ \p -> imageResPixels (castPtr p) w h stride (toPixelFormat fmt)

imagePixelsUpdate :: Word64 -> B.ByteString -> Word32 -> Word32 -> Word32 -> PixelFormat -> IO Bool
imagePixelsUpdate res bs w h stride fmt
  | not (validPixels bs w h stride) = pure False
  | otherwise = (/= 0) <$> BU.unsafeUseAsCString bs (\p -> imageResUpdate res (castPtr p) w h stride (toPixelFormat fmt))

imagePixelsFree :: Word64 -> IO ()
imagePixelsFree = imageResFree

animationsEnabled :: IO Bool
animationsEnabled = (/= 0) <$> animationsEnabledC

setAnimations :: Int -> IO ()
setAnimations = animationsOverride . fromIntegral

systemDark :: IO Bool
systemDark = (/= 0) <$> systemDarkC

setBackdrop :: Backdrop -> IO Bool
setBackdrop b = (/= 0) <$> setBackdropC (case b of BackdropNone -> backdropNone; BackdropMica -> backdropMica; BackdropMicaAlt -> backdropMicaAlt; BackdropAcrylic -> backdropAcrylic)

navTransition :: XEnum m => Int -> Int -> m -> Word32
navTransition prev next mode = fromIntegral (navTransitionC (fromIntegral prev) (fromIntegral next) (fromIntegral (toC mode)))
