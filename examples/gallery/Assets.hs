module Assets (asset, wallpaper) where

import System.Directory (doesFileExist)
import System.Environment (lookupEnv)
import System.IO.Unsafe (unsafePerformIO)
import Data.Word (Word64)
import Xent (imageSource)

assetDir :: FilePath
assetDir = unsafePerformIO (maybe "examples\\gallery\\assets" id <$> lookupEnv "GALLERY_ASSETS")
{-# NOINLINE assetDir #-}

asset :: FilePath -> Word64
asset name = unsafePerformIO (imageSource (assetDir ++ "\\" ++ name))
{-# NOINLINE asset #-}

wallpaper :: Word64
wallpaper = unsafePerformIO $ do
  let path = "C:\\Windows\\Web\\Wallpaper\\Windows\\img0.jpg"
  exists <- doesFileExist path
  if exists then imageSource path else pure (asset "frame.png")
{-# NOINLINE wallpaper #-}
