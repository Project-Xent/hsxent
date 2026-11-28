{-# LANGUAGE AllowAmbiguousTypes #-}
{-# LANGUAGE DefaultSignatures #-}
{-# LANGUAGE DerivingVia #-}

module Xent.Hot
  ( App (..)
  , runApp
  , HotModel (..)
  , Tree
  , hot
  , waitForChange
  ) where

import Control.Concurrent (forkOS, threadDelay)
import Control.Concurrent.MVar (newEmptyMVar, putMVar, takeMVar, tryPutMVar)
import Control.Exception (SomeException, evaluate, finally, try)
import Control.Monad (forM, void)
import Data.Bifunctor (first)
import Data.Dynamic (Dynamic, fromDynamic, toDyn)
import Data.IORef
import Data.Int (Int16, Int32, Int64, Int8)
import Data.Kind (Type)
import Data.List (intercalate, isSuffixOf)
import qualified Data.Map.Strict as M
import qualified Data.Set as S
import qualified Data.Text as T
import Data.Time.Clock (UTCTime)
import Data.Typeable (Typeable)
import Data.Word (Word16, Word32, Word64, Word8)
import GHC.Generics
import System.Directory (doesDirectoryExist, getModificationTime, listDirectory)
import System.IO (hPutStrLn, stderr)
import Foreign.Ptr (Ptr, nullPtr)
import Foreign.StablePtr (castPtrToStablePtr, castStablePtrToPtr, deRefStablePtr, newStablePtr)
import Xent.Runtime

data App model msg = App
  { appWindow :: Window
  , appInitial :: model
  , appUpdate :: msg -> model -> model
  , appView :: model -> El msg
  }

runApp :: App model msg -> IO ()
runApp a = run (appWindow a) (appInitial a) (appUpdate a) (appView a)

data Tree = Leaf Dynamic | Con String [(String, Tree)] | List [Tree]

type Resets = [String]

-- | Values a hot reload can carry into the reloaded Model type. Derive 'Generic' and write an empty
-- instance; fields are matched by name (by position for non-record constructors), constructors by name.
class HotModel a where
  encode :: a -> Tree
  decode :: Tree -> Maybe a
  migrate :: Tree -> a -> (a, Resets)
  default encode :: (Generic a, GHot (Rep a)) => a -> Tree
  encode = gencode . from
  default decode :: (Generic a, GHot (Rep a)) => Tree -> Maybe a
  decode t = to <$> gdecode t
  default migrate :: (Generic a, GHot (Rep a)) => Tree -> a -> (a, Resets)
  migrate t d = first to (gmigrate t (from d))

newtype Base a = Base a

instance Typeable a => HotModel (Base a) where
  encode (Base a) = Leaf (toDyn a)
  decode (Leaf d) = Base <$> fromDynamic d
  decode _ = Nothing
  migrate t d = maybe (d, [""]) (\v -> (v, [])) (decode t)

deriving via Base Int instance HotModel Int
deriving via Base Integer instance HotModel Integer
deriving via Base Int8 instance HotModel Int8
deriving via Base Int16 instance HotModel Int16
deriving via Base Int32 instance HotModel Int32
deriving via Base Int64 instance HotModel Int64
deriving via Base Word instance HotModel Word
deriving via Base Word8 instance HotModel Word8
deriving via Base Word16 instance HotModel Word16
deriving via Base Word32 instance HotModel Word32
deriving via Base Word64 instance HotModel Word64
deriving via Base Double instance HotModel Double
deriving via Base Float instance HotModel Float
deriving via Base Bool instance HotModel Bool
deriving via Base Char instance HotModel Char
deriving via Base () instance HotModel ()
deriving via Base T.Text instance HotModel T.Text

instance HotModel a => HotModel [a] where
  encode = List . map encode
  decode (List ts) = mapM decode ts
  decode _ = Nothing
  migrate t d = maybe (d, [""]) (\v -> (v, [])) (decode t)

instance HotModel a => HotModel (Maybe a)
instance (HotModel a, HotModel b) => HotModel (Either a b)
instance (HotModel a, HotModel b) => HotModel (a, b)
instance (HotModel a, HotModel b, HotModel c) => HotModel (a, b, c)

instance (Ord k, HotModel k, HotModel v) => HotModel (M.Map k v) where
  encode = encode . M.toList
  decode t = M.fromList <$> decode t
  migrate t d = maybe (d, [""]) (\v -> (v, [])) (decode t)

instance (Ord a, HotModel a) => HotModel (S.Set a) where
  encode = encode . S.toList
  decode t = S.fromList <$> decode t
  migrate t d = maybe (d, [""]) (\v -> (v, [])) (decode t)

class GHot (f :: Type -> Type) where
  gencode :: f p -> Tree
  gdecode :: Tree -> Maybe (f p)
  gmigrate :: Tree -> f p -> (f p, Resets)
  ghas :: String -> Bool

instance GHot f => GHot (D1 c f) where
  gencode (M1 x) = gencode x
  gdecode t = M1 <$> gdecode t
  gmigrate t (M1 x) = first M1 (gmigrate t x)
  ghas = ghas @f

instance (GHot f, GHot g) => GHot (f :+: g) where
  gencode (L1 x) = gencode x
  gencode (R1 x) = gencode x
  gdecode t@(Con n _)
    | ghas @f n = L1 <$> gdecode t
    | ghas @g n = R1 <$> gdecode t
  gdecode _ = Nothing
  gmigrate t (L1 x) = sumMigrate t L1 x (ghas @f) (fmap R1 (gdecode t))
  gmigrate t (R1 x) = sumMigrate t R1 x (ghas @g) (fmap L1 (gdecode t))
  ghas n = ghas @f n || ghas @g n

sumMigrate :: GHot f => Tree -> (f p -> s) -> f p -> (String -> Bool) -> Maybe s -> (s, Resets)
sumMigrate t@(Con n _) wrap x here other
  | here n = first wrap (gmigrate t x)
  | Just v <- other = (v, [])
sumMigrate _ wrap x _ _ = (wrap x, [""])

instance (Constructor c, GFields f) => GHot (C1 c f) where
  gencode m@(M1 x) = Con (conName m) (fst (genc 0 x))
  gdecode (Con n fs) | n == conName (undefined :: C1 c f ()) = M1 . fst <$> gdec fs 0
  gdecode _ = Nothing
  gmigrate (Con n fs) m@(M1 x) | n == conName m = let (v, rs, _) = gmig fs 0 x in (M1 v, rs)
  gmigrate _ d = (d, [""])
  ghas n = n == conName (undefined :: C1 c f ())

instance GHot V1 where
  gencode _ = Con "" []
  gdecode _ = Nothing
  gmigrate _ d = (d, [""])
  ghas _ = False

class GFields (f :: Type -> Type) where
  genc :: Int -> f p -> ([(String, Tree)], Int)
  gdec :: [(String, Tree)] -> Int -> Maybe (f p, Int)
  gmig :: [(String, Tree)] -> Int -> f p -> (f p, Resets, Int)

instance GFields U1 where
  genc i _ = ([], i)
  gdec _ i = Just (U1, i)
  gmig _ i U1 = (U1, [], i)

instance (GFields f, GFields g) => GFields (f :*: g) where
  genc i (a :*: b) = let (x, j) = genc i a; (y, k) = genc j b in (x ++ y, k)
  gdec fs i = do
    (a, j) <- gdec fs i
    (b, k) <- gdec fs j
    pure (a :*: b, k)
  gmig fs i (a :*: b) = let (x, r1, j) = gmig fs i a; (y, r2, k) = gmig fs j b in (x :*: y, r1 ++ r2, k)

fieldKey :: String -> Int -> String
fieldKey "" i = '#' : show (i + 1)
fieldKey n _ = n

prefix :: String -> String -> String
prefix k "" = k
prefix k p = k ++ "." ++ p

instance (Selector s, HotModel t) => GFields (S1 s (Rec0 t)) where
  genc i m@(M1 (K1 v)) = ([(fieldKey (selName m) i, encode v)], i + 1)
  gdec fs i = do
    t <- lookup (fieldKey (selName (undefined :: S1 s (Rec0 t) ())) i) fs
    v <- decode t
    pure (M1 (K1 v), i + 1)
  gmig fs i m@(M1 (K1 v)) =
    let k = fieldKey (selName m) i
     in case lookup k fs of
          Nothing -> (m, [], i + 1)
          Just t -> let (v', rs) = migrate t v in (M1 (K1 v'), map (prefix k) rs, i + 1)

data Live = forall model msg. Live (Session model msg) (model -> Tree) Int

foreign import ccall unsafe "hsx_hot_get" hotGet :: IO (Ptr ())
foreign import ccall unsafe "hsx_hot_set" hotSet :: Ptr () -> IO ()

-- GHCi reverts every CAF on :reload, package code included, so the session lives behind a C global.
liveRef :: IO (IORef (Maybe Live))
liveRef = do
  p <- hotGet
  if p /= nullPtr
    then deRefStablePtr (castPtrToStablePtr p)
    else do
      ref <- newIORef Nothing
      sp <- newStablePtr ref
      hotSet (castStablePtrToPtr sp)
      pure ref

readLive :: IO (Maybe Live)
readLive = liveRef >>= readIORef

writeLive :: Maybe Live -> IO ()
writeLive v = liveRef >>= (`writeIORef` v)

say :: String -> IO ()
say s = hPutStrLn stderr ("[hot] " ++ s)

-- | Starts the app on its own thread, or installs the reloaded code into the running one.
hot :: HotModel model => App model msg -> IO ()
hot a = readLive >>= maybe (start a) (swap a)

start :: HotModel model => App model msg -> IO ()
start a = do
  ready <- newEmptyMVar
  let session = runSession (appWindow a) (appInitial a) (appUpdate a) (appView a) $ \s -> do
        writeLive (Just (Live s encode 0))
        putMVar ready ()
  void . forkOS $ session `finally` (writeLive Nothing >> tryPutMVar ready ())
  takeMVar ready
  say "loaded"

swap :: forall model msg. HotModel model => App model msg -> Live -> IO ()
swap a (Live s enc gen) = do
  alive <- invokeOn s $ do
    _ <- drainSession s
    old <- readIORef (sessionModel s)
    let (model, resets) = migrate (enc old) (appInitial a)
    checked <- try (evaluate (length resets `seq` forceEl (appView a model)))
    case checked of
      Left (e :: SomeException) -> hPutStrLn stderr (show e) >> say "new view failed, kept the previous one"
      Right () -> do
        s' <- swapSession s model (appUpdate a) (appView a)
        writeLive (Just (Live s' (encode @model) (gen + 1)))
        report resets (gen + 1)
  if alive then pure () else say "the window is closed"

report :: Resets -> Int -> IO ()
report [] gen = say ("reloaded, generation " ++ show gen)
report rs gen = do
  say ("Model changed; reset to initial values: " ++ intercalate ", " (map (\r -> if null r then "Model" else r) rs))
  say ("reloaded, generation " ++ show gen)

skipped :: [FilePath]
skipped = ["dist-newstyle", ".git", "build", ".stack-work", "node_modules"]

scan :: FilePath -> IO (M.Map FilePath UTCTime)
scan dir = do
  names <- listDirectory dir
  parts <- forM [dir ++ "/" ++ n | n <- names, n `notElem` skipped] $ \p -> do
    isDir <- doesDirectoryExist p
    if isDir
      then scan p
      else if ".hs" `isSuffixOf` p then M.singleton p <$> getModificationTime p else pure M.empty
  pure (M.unions parts)

-- | Blocks until a @.hs@ file under the directory changes and the changes settle; False once the window
-- is closed.
waitForChange :: FilePath -> IO Bool
waitForChange dir = scan dir >>= poll
  where
    running = maybe False (const True) <$> readLive
    poll base = do
      threadDelay 250000
      up <- running
      now <- scan dir
      if not up then pure False else if now /= base then settle now else poll base
    settle prev = do
      threadDelay 200000
      now <- scan dir
      if now == prev then pure True else settle now
