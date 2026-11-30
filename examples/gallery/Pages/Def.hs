{-# LANGUAGE ExistentialQuantification #-}

module Pages.Def (PageDef (..), stepPage, viewPage) where

import Data.Dynamic (Dynamic, Typeable, fromDynamic, toDyn)
import Data.Maybe (fromMaybe)
import Xent (El)

data PageDef
  = forall s m. (Typeable s, Typeable m) => PageDef s (m -> s -> s) (s -> El m)
  | forall s m. (Typeable s, Typeable m) => PageDefIO s (m -> s -> (s, IO ())) (s -> El m)

stepPage :: PageDef -> Maybe Dynamic -> Dynamic -> (Dynamic, IO ())
stepPage (PageDef s0 upd _) cur msg = stepPage (PageDefIO s0 (\m s -> (upd m s, pure ())) undefined) cur msg
stepPage (PageDefIO s0 upd _) cur msg = case fromDynamic msg of
  Just m -> let (s, effect) = upd m (fromMaybe s0 (cur >>= fromDynamic)) in (toDyn s, effect)
  Nothing -> (fromMaybe (toDyn s0) cur, pure ())

viewPage :: PageDef -> Maybe Dynamic -> El Dynamic
viewPage (PageDef s0 _ view) cur = fmap toDyn (view (fromMaybe s0 (cur >>= fromDynamic)))
viewPage (PageDefIO s0 _ view) cur = fmap toDyn (view (fromMaybe s0 (cur >>= fromDynamic)))
