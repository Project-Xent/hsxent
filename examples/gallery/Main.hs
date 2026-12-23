{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Backdrop (fromIndex, load)
import Common
import Data.Dynamic (Dynamic, toDyn)
import qualified Data.Map.Strict as M
import qualified Data.Maybe as Maybe
import GalleryPages
import qualified Pages.All as All
import Pages.Def (PageDef (..), stepPage, viewPage)
import qualified Pages.Home as Home
import qualified Pages.Materials as Materials
import qualified Pages.Settings as Settings
import qualified Pages.Textbox as Textbox
import Xent.Prelude
import Xent.Attr (appTitle, back_button, display, flow, page_key, settings_visible, slot, transition, windowTitlebar)

data Model = Model
  { page :: Page
  , previous :: Page
  , query :: Text
  , rtl :: Bool
  , topNav :: Bool
  , states :: M.Map Page Dynamic
  }

data Msg
  = Nav Int
  | SearchText Text
  | SearchQuery Text
  | Shell Settings.SettingsMsg
  | Pg Page Dynamic

go :: Page -> Model -> Model
go p m
  | p == page m = m
  | otherwise = m {previous = page m, page = p, states = left}
  where
    left = if page m == PageTextbox then M.adjust Textbox.leave PageTextbox (states m) else states m

update :: Msg -> Model -> (Model, IO ())
update (Pg p d) m = case M.lookup p All.registry of
  Just def ->
    let (state, effect) = stepPage def (M.lookup p (states m)) d
     in (m {states = M.insert p state (states m)}, effect)
  Nothing -> (m, pure ())
update msg m = (pureUpdate msg m, pure ())

pureUpdate :: Msg -> Model -> Model
pureUpdate (Nav i) m = go (entryPage (entries !! i)) m
pureUpdate (SearchText t) m = m {query = t}
pureUpdate (SearchQuery t) m = case find t of
  Just p -> (go p m) {query = ""}
  Nothing -> m
pureUpdate (Shell (Settings.SetRtl v)) m = m {rtl = v}
pureUpdate (Shell (Settings.SetTopNav v)) m = m {topNav = v}
pureUpdate _ m = m

pageView :: Model -> El Msg
pageView m
  | isCategory p = category p
  | p == PageSettings = fmap Shell (Settings.view (rtl m) (topNav m))
  | otherwise = case M.lookup p All.registry of
      Just def -> fmap (Pg p) (viewPage def (M.lookup p (states m)))
      Nothing -> Home.view
  where
    p = page m

search' :: Model -> El Msg
search' m =
  navslot
    [keyText "control-search", slot #search]
    [ suggest
        "Search controls"
        [text' (query m), items (search (query m)), icon "Search", onChange SearchText, onQuery (\(QueryEvent t _) -> SearchQuery t)]
    ]

view :: Model -> El Msg
view m =
  column
    [grow 1, items #stretch, flow (if rtl m then #rtl else #ltr)]
    [ nav
        [ items navItems
        , sel (fromEnum (page m))
        , display mode
        , windowTitlebar #tall
        , back_button #collapsed
        , appTitle "FluXent Gallery"
        , settings_visible False
        , grow 1
        , onSelect Nav
        ]
        [search' m, body]
    ]
  where
    mode = if topNav m then #top else #auto :: NavPaneMode
    transitionKind = toEnum (fromIntegral (navTransition (fromEnum (previous m)) (fromEnum (page m)) mode)) :: NavTransitionKind
    body =
      frame
        [keyText "page-frame", grow 1, transition transitionKind, page_key (fromEnum (page m) + 1)]
        [scroll [key (fromEnum (page m)), grow 1, fill True, items #stretch] [column [px 36, py 28, items #stretch, fill True] [pageView m]]]

main :: IO ()
main = do
  saved <- load
  let model0 = Model PageHome PageHome "" False False (M.fromList [(PageMaterials, toDyn (Materials.withBackdrop saved))])
  runIO defaultWindow {title = "FluXent Gallery (Haskell)", width = 1100, height = 760, backdrop = fromIndex saved} model0 update view
