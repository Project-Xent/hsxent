{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Badge (page) where

import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import Xent.Attr (badgemode)
import qualified Xent.A11y as A

newtype State = State Int

newtype Msg = Delta Int

update :: Msg -> State -> State
update (Delta d) (State v) = State (P.max 0 (v + d))

view :: State -> El Msg
view (State v) =
  column
    [gap 20, items #stretch]
    [ pageHeader "InfoBadge" "InfoBadges are non-intrusive notification indicators: dot, number, or icon."
    , example "Dot, numeric, and icon badges sharing one counter." $
        demo
          [ row
              [gap 24, items #center, wrap #wrap]
              [ badge []
              , badge [badgemode #number, value v]
              , badge [badgemode #icon, icon "Mail"]
              , iconbutton [icon "Add", onInvoke (Delta 1), a11y [A.name "Add"]]
              , iconbutton [icon "Minus", onInvoke (Delta (-1)), a11y [A.name "Minus"]]
              ]
          ]
          ("Badge value: " <> shown v)
    ]

page :: PageDef
page = PageDef (State 5) update view
