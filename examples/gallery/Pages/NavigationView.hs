{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.NavigationView (page) where

import Common hiding (navItems)
import qualified Data.List as L
import Pages.Def
import Xent.Attr
  ( always_show_header
  , back_enabled
  , display
  , followfocus
  , is_back
  , openlen
  , page_key
  , pane_title
  , settings_visible
  , showtoggle
  , slot
  , transition
  )
import Xent.Prelude

data Place = None | Home | Documents | Specs | Drafts | Favorites | Help | Settings
  deriving (Eq, Enum, Show)

data Visit = Visit {place :: Place, visitTransition :: NavTransitionKind}

data Option = HideSettings | HideHeader | HideToggle | NarrowPane | FollowFocus
  deriving (Eq)

data State = State
  { back :: [Visit]
  , now :: Visit
  , forward :: [Visit]
  , wentBack :: Bool
  , modeIx :: Int
  , displayMode :: NavDisplayMode
  , paneEvents :: Int
  , docsLoaded :: Bool
  , docsExpanded :: Bool
  , optionsOn :: [Option]
  }

data Msg
  = Select Int
  | PickSettings
  | Back
  | Forward
  | Mode Int
  | Expand Int Bool
  | Display Int
  | PaneEvent
  | Toggle Option Bool

settingsIndex :: Int
settingsIndex = -2

modes :: [(Text, NavPaneMode)]
modes = [("LeftCompact", #leftCompact), ("LeftMinimal", #leftMinimal), ("Top", #top), ("Left", #left), ("Auto", #auto)]

modeOf :: State -> NavPaneMode
modeOf s = snd (modes !! modeIx s)

entriesOf :: State -> [(Place, NavItem NavKind BadgeMode)]
entriesOf s =
  [ (None, navItem #header "Tools")
  , (Home, (navItem #item "Home") {navIcon = Just "Home"})
  , (Documents, (navItem #item "Documents") {navIcon = Just "Folder", navExpanded = docsExpanded s, navUnrealized = not (docsLoaded s)})
  ]
    ++ [ entry
       | docsLoaded s
       , entry <-
           [ (Specs, (navItem #child "Specs") {navIcon = Just "Document"})
           , (Drafts, (navItem #child "Drafts") {navIcon = Just "Edit"})
           ]
       ]
    ++ [ (Favorites, (navItem #item "Favorites") {navIcon = Just "Favorite", navBadge = Just (NavBadge #number 3 Nothing)})
       , (None, navItem #footerHeader "Info")
       , (Help, (navItem #footer "Help") {navIcon = Just "Help", navBadge = Just (NavBadge #dot 0 Nothing)})
       ]

indexOf' :: State -> Place -> Int
indexOf' _ Settings = settingsIndex
indexOf' s target = maybe (-1) id (L.elemIndex target (map fst (entriesOf s)))

placeAt :: State -> Int -> Place
placeAt s i
  | i == settingsIndex = Settings
  | i >= 0 && i < length places = places !! i
  | otherwise = None
  where
    places = map fst (entriesOf s)

navigate :: Place -> State -> State
navigate target s
  | target == None || target == place (now s) = s
  | otherwise = s {back = now s : back s, now = Visit target moved, forward = [], wentBack = False}
  where
    moved = toEnum (fromIntegral (navTransition (indexOf' s (place (now s))) (indexOf' s target) (modeOf s)))

update :: Msg -> State -> State
update (Select i) s = navigate (placeAt s i) s
update PickSettings s = navigate Settings s
update Back s = case back s of
  v : rest -> s {back = rest, now = v {visitTransition = visitTransition (now s)}, forward = now s : forward s, wentBack = True}
  [] -> s
update Forward s = case forward s of
  v : rest -> s {back = now s : back s, now = v, forward = rest, wentBack = False}
  [] -> s
update (Mode i) s = if i >= 0 && i < length modes then s {modeIx = i} else s
update (Expand i v) s
  | placeAt s i == Documents = s {docsExpanded = v, docsLoaded = docsLoaded s || v}
  | otherwise = s
update (Display m) s = s {displayMode = toEnum m}
update PaneEvent s = s {paneEvents = paneEvents s + 1}
update (Toggle o v) s = s {optionsOn = [o | v] ++ filter (/= o) (optionsOn s)}

isOn :: State -> Option -> Bool
isOn s o = o `elem` optionsOn s

options :: State -> El Msg
options s =
  row
    [gap 12, items #center, wrap #wrap]
    [ combo "Pane display mode" [items (map fst modes), sel (modeIx s), onSelect Mode]
    , button "Forward" [enabled (not (null (forward s))), onInvoke Forward]
    , option "Hide Settings" HideSettings
    , button "Select Settings" [onInvoke PickSettings]
    , option "Hide page header outside Minimal" HideHeader
    , option "Hide pane toggle" HideToggle
    , option "OpenPaneLength 240" NarrowPane
    , option "SelectionFollowsFocus" FollowFocus
    ]
  where
    option name o = checkbox name [checked (isOn s o), onChange (Toggle o)]

slots :: State -> [El Msg]
slots s =
  [ navslot [keyText "pane-header", slot #header] [row [h 48, items #center] [text "Menu" [fontsize 14, textwrap False]]]
  | modeOf s == #top
  ]
    ++ [ navslot [keyText "pane-footer", slot #footer] [text "Pane footer" [fontsize 12, margin 12 4 12 4]]
       , navslot [keyText "search", slot #search] [suggest "Find a page" [items ["Documents", "Favorites" :: Text], icon "Search"]]
       , navslot [keyText "page-header", slot #pageHeader] [text "Page header" [fontsize 28, fontweight #semiBold, margin 16 8 16 0]]
       , navslot [keyText "content-overlay", slot #contentOverlay] [text "Navigation preview" [fontsize 12, margin 8 6 8 6]]
       ]

body :: State -> El Msg
body s =
  frame
    [keyText "frame", grow 1, page_key at, transition (visitTransition (now s)), is_back (wentBack s)]
    [ column
        [key at, gap 6, padding 16 12 16 12]
        [text ("Selected: " <> shown (place (now s))) [fontsize 14], text status [fontsize 12]]
    ]
  where
    at = fromEnum (place (now s))
    displayName = case displayMode s of
      NavDisplayModeMinimal -> "Minimal"
      NavDisplayModeCompact -> "Compact"
      NavDisplayModeExpanded -> "Expanded"
    status =
      "DisplayMode: " <> displayName <> " | Pane events: " <> shown (paneEvents s)
        <> " | BackStack: " <> shown (length (back s))
        <> " | ForwardStack: " <> shown (length (forward s))

view :: State -> El Msg
view s =
  column
    [gap 16, items #stretch]
    [ pageHeader "NavigationView" "Try the pane modes, Back, and the built-in Settings item."
    , options s
    , nav
        ( [ h 440
          , items (map snd (entriesOf s))
          , sel (indexOf' s (place (now s)))
          , display (modeOf s)
          , pane_title "Navigation"
          , settings_visible (not (isOn s HideSettings))
          , always_show_header (not (isOn s HideHeader))
          , showtoggle (not (isOn s HideToggle))
          , followfocus (isOn s FollowFocus)
          , back_enabled (not (null (back s)))
          , onBackrequested Back
          , onSelect Select
          , onExpand (\(IndexBoolEvent i v) -> Expand i v)
          , onDisplaychanged Display
          , onOpening PaneEvent
          , onOpened PaneEvent
          , onClosing PaneEvent
          , onClosed PaneEvent
          ]
            ++ [openlen 240 | isOn s NarrowPane]
        )
        (slots s ++ [body s])
    ]

page :: PageDef
page = PageDef (State [] (Visit Home #suppress) [] False 0 #compact 0 False False []) update view
