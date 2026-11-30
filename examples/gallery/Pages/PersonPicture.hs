{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.PersonPicture (page) where

import Assets
import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import Xent.Attr (badgeglyph, badgeimage, badgetext, badgevalue, group, initials)

data State = State Int Bool

data Msg = Badge Int | Group Bool

update :: Msg -> State -> State
update (Badge d) (State b g) = State (P.max 0 (b + d)) g
update (Group v) (State b _) = State b v

labeled :: Text -> El msg -> El msg
labeled caption avatar' = column [gap 8, items #center] [avatar', text caption [fontsize 12]]

view :: State -> El Msg
view (State badge' isGroup) =
  column
    [gap 20, items #stretch]
    [ pageHeader "PersonPicture" "A circular avatar that shows a profile photo, initials derived from a display name, or a placeholder glyph — with an optional badge."
    , example "Content modes." $
        row
          [gap 24, items #start, wrap #wrap]
          [ labeled "Display name" (avatar [text' "John Smith"])
          , labeled "Initials" (avatar [initials "AB"])
          , labeled "Placeholder" (avatar [])
          , labeled "Group" (avatar [group True])
          ]
    , example "Badges." $
        row
          [gap 24, items #start, wrap #wrap]
          [ labeled "Number" (avatar [text' "Ada Lovelace", badgevalue 4, badgetext "messages"])
          , labeled "Overflow" (avatar [text' "Grace Hopper", badgevalue 128])
          , labeled "Glyph" (avatar [text' "Alan Turing", badgeglyph "Mail"])
          , labeled "Image" (avatar [text' "Katherine Johnson", badgeimage wallpaper, badgetext "landscape photo"])
          ]
    , example "Live badge + group toggle." $
        card
          [gap 16, items #center]
          [ avatar [w 96, h 96, text' "Fluxent User", badgevalue badge', group isGroup]
          , row
              [gap 12, items #center, wrap #wrap]
              [button "Badge -" [onInvoke (Badge (-1))], text ("Badge: " <> shown badge') [fontsize 13], button "Badge +" [onInvoke (Badge 1)]]
          , checkbox "Group mode" [checked isGroup, onChange Group]
          ]
    ]

page :: PageDef
page = PageDef (State 0 False) update view
