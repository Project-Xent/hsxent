{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.TreeView (page) where

import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude

data State = State {rowSel :: Int, invokedRow :: Int, docsExpanded :: Bool, picturesExpanded :: Bool}

data Msg = Select Int | Invoke Int | Expand Int Bool

update :: Msg -> State -> State
update (Select i) s = s {rowSel = P.max 0 i}
update (Invoke i) s = s {invokedRow = i}
update (Expand 0 e) s = s {docsExpanded = e}
update (Expand i e) s = if i == pictures then s {picturesExpanded = e} else s
  where
    pictures = if docsExpanded s then 3 else 1

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "TreeView" "Hierarchical data flattened into a virtualized list. Chevron toggles expand; row selects and invokes."
    , example "Sample folder tree." $
        column
          [gap 12, items #stretch]
          [ tree
              [ h 280
              , items roots
              , sel (rowSel s)
              , onSelect (\(IndexBoolEvent i _) -> Select i)
              , onInvoke Invoke
              , onExpand (\(IndexBoolEvent i e) -> Expand i e)
              ]
              []
          , text (if rowSel s > 0 then "Selected flat row: " <> shown (rowSel s - 1) else "Nothing selected.") [fontsize 13]
          , text (if invokedRow s >= 0 then "Last invoked: " <> shown (invokedRow s) else "Double-click a row to invoke.") [fontsize 13]
          ]
    ]
  where
    roots =
      [ (treeNode "Documents") {treeIcon = Just "Folder", treeExpanded = docsExpanded s, treeChildren = [treeNode "Proposal.docx", treeNode "Budget.xlsx"]}
      , (treeNode "Pictures") {treeIcon = Just "Pictures", treeExpanded = picturesExpanded s, treeChildren = [treeNode "Vacation", treeNode "Screenshots"]}
      , (treeNode "Music") {treeIcon = Just "MusicNote"}
      ]

page :: PageDef
page = PageDef (State 0 (-1) True False) update view
