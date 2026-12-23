{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TeachingTip (page) where

import Common
import Pages.Def
import Xent.Prelude
import Xent.Attr (action, actionaccent, constrain, heroplacement, open, subtitle, tipslot, untargeted)

data State = State {isOpen :: Bool, actions :: Int, reason :: Int, hero :: Int, unconstrained :: Bool}

data Msg = Toggle | Action | Close Int | Hero | Unconstrain Bool

heroes :: [(TeachTipHeroPlacement, Text)]
heroes = [(#auto, "Auto"), (#top, "Top"), (#bottom, "Bottom")]

update :: Msg -> State -> State
update Toggle s = s {isOpen = not (isOpen s)}
update Action s = s {actions = actions s + 1}
update (Close r) s = s {isOpen = False, reason = r}
update Hero s = s {hero = (hero s + 1) `mod` length heroes}
update (Unconstrain v) s = s {unconstrained = v}

heroBanner :: El msg
heroBanner =
  navslot
    [keyText "hero", tipslot #hero]
    [ styled noStyle {styleBg = Just 0x0078D433} $
        column [p 12, items #center] [text "HERO BANNER" [fontsize 12, fontweight #semiBold]]
    ]

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "TeachingTip" "A lightweight teaching surface with subtitle, action, and close affordances."
    , example "TeachingTip with HeroContent, custom Content, and ShouldConstrainToRootBounds." $
        demo
          [ column
              [gap 8]
              [ row
                  [gap 8]
                  [ button (if isOpen s then "Hide tip" else "Show tip") [onInvoke Toggle]
                  , button ("Hero: " <> snd (heroes !! hero s)) [onInvoke Hero]
                  ]
              , checkbox "Unconstrained to window bounds" [checked (unconstrained s), onChange Unconstrain]
              ]
          ]
          (if isOpen s then "Tip is open." else "Tip is closed.")
    , teachtip
        "Welcome to FluXent"
        [ open (isOpen s)
        , subtitle "Explore the WinUI 3 control gallery."
        , icon "Lightbulb"
        , action "Got it"
        , actionaccent True
        , untargeted True
        , onInvoke Action
        , constrain (not (unconstrained s))
        , heroplacement (fst (heroes !! hero s))
        , onClose Close
        ]
        [heroBanner, text "Custom body content inside MainContentPresenter." [fontsize 12]]
    , example "Tip events." $
        cardOf [text ("Action clicks: " <> shown (actions s) <> ". Last close reason: " <> shown (reason s) <> ".") [fontsize 13]]
    ]

page :: PageDef
page = PageDef (State False 0 (-1) 0 False) update view
