{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.SettingsControls (page) where

import Common
import Pages.Def
import Xent.Attr (actionvisible, align, clickable, description, expanded, settingsslot)
import Xent.Prelude

data State = State {switches :: [Bool], theme' :: Int, clicks :: [Int], isExpanded :: Bool, isChecked :: Bool}

data Msg = Switch Int Bool | Theme Int | Click Int | Expand Bool | Check Bool | Reset

setAt :: Int -> a -> [a] -> [a]
setAt i v xs = [if n == i then v else x | (n, x) <- zip [0 ..] xs]

update :: Msg -> State -> State
update (Switch slot v) s = s {switches = setAt slot v (switches s)}
update (Theme i) s = s {theme' = i}
update (Click slot) s = s {clicks = setAt slot (clicks s !! slot + 1) (clicks s)}
update (Expand v) s = s {isExpanded = v}
update (Check v) s = s {isChecked = v}
update Reset s = s {clicks = setAt 2 0 (setAt 3 0 (clicks s)), isChecked = False}

section :: Text -> El msg
section name = text name [fontsize 14, fontweight #semiBold, ml 1, mt 30, mb 6]

switch :: State -> Int -> El Msg
switch s slot = toggleswitch [checked (switches s !! slot), onChange (Switch slot)]

clicked :: State -> Int -> Text
clicked s slot = "Clicked " <> shown (clicks s !! slot) <> " times."

expanderDemo :: State -> El Msg
expanderDemo s =
  settingsexpander
    "SettingsExpander"
    [ icon "\xE91B"
    , description "The header keeps its own control; the items are revealed below it."
    , expanded (isExpanded s)
    , onToggle Expand
    ]
    [ navslot [keyText "content", settingsslot #headerContent] [button "Reset" [style #accent, onInvoke Reset]]
    , settingscard "A basic SettingsCard within a SettingsExpander" [description (clicked s 2)] [button "Button" [onInvoke (Click 2)]]
    , settingscard
        "Item can be clicked too"
        [description ("The whole row is one button. " <> clicked s 3), clickable True, onInvoke (Click 3)]
        []
    , settingscard "" [align #left] [checkbox "Left-aligned content" [checked (isChecked s), onChange Check]]
    ]

narrow :: State -> Int -> Int -> El Msg
narrow s i width' =
  settingscard
    (shown width' <> " px wide")
    [icon "\xE701", w (fromIntegral width'), description "Below 476 the content wraps; below 286 the icon hides."]
    [switch s (2 + i)]

view :: State -> El Msg
view s =
  column
    [gap 4, items #stretch]
    ( [ pageHeader "SettingsCard & SettingsExpander" "Rows for a settings page, with a header and a control."
      , section "Cards"
      , settingscard "Toggle card" [icon "\xE716", description "A card that hosts a ToggleSwitch."] [switch s 0]
      , settingscard
          "App theme"
          [icon "\xE799", description "A card that hosts a ComboBox."]
          [combo "" [items ["Light", "Dark", "Use system setting"], sel (theme' s), onSelect Theme]]
      , settingscard "Clickable card" [icon "\xE768", description (clicked s 0), clickable True, onInvoke (Click 0)] []
      , settingscard
          "Clickable card without the action icon"
          [icon "\xE72E", description (clicked s 1), clickable True, actionvisible False, onInvoke (Click 1)]
          []
      , settingscard "Disabled card" [icon "\xE701", description "Its content is disabled with it.", enabled False] [switch s 1]
      , section "Expander"
      , expanderDemo s
      , section "Narrow widths"
      ]
        ++ zipWith (narrow s) [0 ..] [560, 420, 260]
    )

page :: PageDef
page = PageDef (State [True, True, True, True, True] 2 [0, 0, 0, 0] True False) update view
