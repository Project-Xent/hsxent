{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.NavigationView (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (always_show_header, back_enabled, display, pane_title, settings_visible, slot)

data State = State {navSel :: Int, hideSettings :: Bool, modeIx :: Int, hideHeader :: Bool}

data Msg = Select Int | Back | HideSettings Bool | Mode Int | PickSettings | HideHeader Bool

settingsIndex, homeIndex :: Int
settingsIndex = -2
homeIndex = 1

modeNames :: [Text]
modeNames = ["LeftCompact", "LeftMinimal", "Top", "Left", "Auto"]

modeValues :: [NavPaneMode]
modeValues = [#leftCompact, #leftMinimal, #top, #left, #auto]

demoItems :: [(NavKind, Maybe Text, Maybe Text)]
demoItems =
  [ (NavKindHeader, Nothing, Just "Tools")
  , (NavKindItem, Just "Home", Just "Home")
  , (NavKindItem, Just "Folder", Just "Documents")
  , (NavKindItem, Just "Favorite", Just "Favorites")
  , (NavKindFooterHeader, Nothing, Just "Info")
  , (NavKindFooter, Just "Help", Just "Help")
  ]

update :: Msg -> State -> State
update (Select i) s = s {navSel = i}
update Back s = s {navSel = homeIndex}
update (HideSettings v) s = s {hideSettings = v}
update (Mode i) s = if i >= 0 && i < length modeValues then s {modeIx = i} else s
update PickSettings s = s {navSel = settingsIndex}
update (HideHeader v) s = s {hideHeader = v}

navTitleOf :: Int -> Text
navTitleOf i
  | i == settingsIndex = "Settings"
  | i >= 0 && i < length demoItems = case demoItems !! i of (_, _, Just l) -> l; _ -> ""
  | otherwise = "None"

view :: State -> El Msg
view s =
  column
    [gap 16, items #stretch]
    [ pageHeader "NavigationView" "Try the pane modes, Back, and the built-in Settings item."
    , row
        [gap 12, items #center, wrap #wrap]
        [ combo "Pane display mode" [items modeNames, sel (modeIx s), onSelect Mode]
        , checkbox "Hide Settings" [checked (hideSettings s), onChange HideSettings]
        , button "Select Settings" [onInvoke PickSettings]
        , checkbox "Hide page header outside Minimal" [checked (hideHeader s), onChange HideHeader]
        ]
    , nav
        [ h 440
        , items demoItems
        , sel (navSel s)
        , display mode'
        , pane_title "Navigation"
        , settings_visible (not (hideSettings s))
        , always_show_header (not (hideHeader s))
        , back_enabled (navSel s /= homeIndex)
        , onBackrequested Back
        , onSelect Select
        ]
        ( [paneHeader | mode' == #top]
            ++ [ navslot [slot #search] [suggest "Find a page" [items ["Documents", "Favorites" :: Text], icon "Search"]]
               , navslot [slot #pageHeader] [text "Page header" [fontsize 28, fontweight #semiBold, margin 16 8 16 0]]
               , navslot [slot #contentOverlay] [text "Navigation preview" [fontsize 12, margin 8 6 8 6]]
               , column [padding 16 12 16 12] [text ("Selected: " <> navTitleOf (navSel s)) [fontsize 14]]
               ]
        )
    ]
  where
    mode' = modeValues !! modeIx s
    paneHeader = navslot [slot #header] [row [h 48, items #center] [text "Menu" [fontsize 14, textwrap False]]]

page :: PageDef
page = PageDef (State homeIndex False 0 False) update view
