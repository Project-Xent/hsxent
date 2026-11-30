module Backdrop (defaultIndex, load, fromIndex, apply) where

import Control.Exception (SomeException, try)
import Data.Char (isSpace)
import System.Environment (lookupEnv)
import Text.Read (readMaybe)
import Xent (Backdrop (..), setBackdrop)

defaultIndex :: Int
defaultIndex = 1

path :: IO (Maybe FilePath)
path = fmap (\d -> d ++ "\\fluxent-gallery.ini") . filterEmpty <$> lookupEnv "LOCALAPPDATA"
  where
    filterEmpty (Just d) | not (null d) = Just d
    filterEmpty _ = Nothing

load :: IO Int
load = do
  p <- path
  contents <- maybe (pure Nothing) (\f -> either (const Nothing) Just <$> (try (readFile f) :: IO (Either SomeException String))) p
  pure $ case contents of
    Just text | Just digits <- stripPrefix' "backdrop=" text, Just v <- readMaybe (trim digits), v >= 0, v <= 3 -> v
    _ -> defaultIndex
  where
    trim = reverse . dropWhile isSpace . reverse . dropWhile isSpace
    stripPrefix' pre s = if take (length pre) s == pre then Just (drop (length pre) s) else Nothing

fromIndex :: Int -> Backdrop
fromIndex 0 = BackdropNone
fromIndex 2 = BackdropMicaAlt
fromIndex 3 = BackdropAcrylic
fromIndex _ = BackdropMica

apply :: Int -> IO ()
apply index = do
  _ <- setBackdrop (fromIndex index)
  p <- path
  maybe (pure ()) (\f -> () <$ (try (writeFile f ("backdrop=" ++ show index ++ "\n")) :: IO (Either SomeException ()))) p
