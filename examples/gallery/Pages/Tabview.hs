{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE OverloadedLabels #-}
{-# LANGUAGE OverloadedStrings #-}

module Pages.Tabview (page) where

import qualified Data.List as L
import Common
import qualified Prelude as P
import Pages.Def
import Xent.Prelude
import Xent.Attr (addvisible, closeoverlay, reorder, widthmode)

data State = State {tabIds :: [Int], nextId :: Int, tabSel :: Int}

data Msg = Select Int | Close Int | Move Int Int | Add

maxTabs :: Int
maxTabs = 8

selectionAfterClose :: State -> Int -> Int
selectionAfterClose s index
  | count == 1 = -1
  | cur > index = tabSel s - 1
  | cur /= index = tabSel s
  | index < count - 1 = index
  | otherwise = count - 2
  where
    count = length (tabIds s)
    cur = P.max 0 (tabSel s)

selectionAfterMove :: Int -> Int -> Int -> Int
selectionAfterMove sel from to
  | sel == from = to
  | from < sel && sel <= to = sel - 1
  | to <= sel && sel < from = sel + 1
  | otherwise = sel

moveTab :: Int -> Int -> State -> State
moveTab from to s
  | from < 0 || to < 0 || from >= n || to >= n = s
  | otherwise = s {tabIds = L.take to rest ++ [tabIds s !! from] ++ L.drop to rest, tabSel = selectionAfterMove (tabSel s) from to}
  where
    n = length (tabIds s)
    rest = L.take from (tabIds s) ++ L.drop (from + 1) (tabIds s)

update :: Msg -> State -> State
update (Select i) s = s {tabSel = i}
update (Close i) s
  | i >= 0 && i < length (tabIds s) = s {tabIds = L.take i (tabIds s) ++ L.drop (i + 1) (tabIds s), tabSel = selectionAfterClose s i}
  | otherwise = s
update (Move a b) s = moveTab a b s
update Add s
  | length (tabIds s) >= maxTabs = s
  | otherwise = s {tabIds = tabIds s ++ [nextId s], nextId = nextId s + 1, tabSel = length (tabIds s)}

view :: State -> El Msg
view s =
  column
    [gap 20, items #stretch]
    [ pageHeader "TabView" "Tabs live in the model: selection, close, and add update the retained control."
    , example "A TabView with closable tabs and an add button." $
        tabs
          [h 280, items [(tabPage ("Document " <> shown i)) {tabIcon = Just "OpenFile"} | i <- tabIds s], sel cur, addvisible True, onSelect Select, onClose Close, onMove (\(MoveEvent a b) -> Move a b), onInvoke Add]
          content
    , example "Compact width mode, OnHover close buttons, non-closable first tab, reorder disabled." $
        tabs
          [ h 160
          , items
              [ (tabPage "Pinned") {tabIcon = Just "Pin", tabClosable = False}
              , (tabPage "Alpha") {tabIcon = Just "Document"}
              , (tabPage "Beta") {tabIcon = Just "Document"}
              ]
          , sel 0
          , widthmode #compact
          , closeoverlay #onHover
          , reorder False
          ]
          [column [p 12] [text "Compact + OnHover close + Pinned tab" []]]
    ]
  where
    cur = if tabSel s >= 0 && tabSel s < length (tabIds s) then tabSel s else 0
    content =
      [ column
          [gap 8, p 16]
          [ text ("Document " <> shown (tabIds s !! cur)) [fontsize 20, fontweight #semiBold]
          , text "This page is a function of the model's selection — the same view subtree follows it." [fontsize 13]
          ]
      | not (null (tabIds s))
      ]

page :: PageDef
page = PageDef (State [1, 2, 3] 4 0) update view
