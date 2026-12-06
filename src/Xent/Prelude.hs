module Xent.Prelude
  ( module Prelude
  , module Xent
  , Text
  , onDraghover
  , onDropfiles
  , onDroptext
  , onDragcompleted
  , onKeydown
  , onKeyup
  , onInvoke
  , onChange
  , onState
  , onRange
  , onScroll
  , onOpened
  , onFailed
  , onSelect
  , onSubmit
  , onToggle
  , onClose
  , onBackrequested
  , onMove
  , onQuery
  , onRating
  , onClick
  , onExpand
  , onRefresh
  , onOpen
  , onValue
  , onDate
  , onResize
  , onFit
  , onReorder
  , w
  , h
  , grow
  , shrink
  , gap
  , p
  , px
  , py
  , m
  , mx
  , my
  , ml
  , mt
  , mr
  , mb
  , padding
  , margin
  , items
  , justify
  , wrap
  , fill
  , alignself
  , fontsize
  , fontweight
  , fontfamily
  , fg
  , textwrap
  , style
  , icon
  , enabled
  , checked
  , sel
  , value
  , tip
  , a11y
  , lang
  , tabstop
  , tabindex
  , tabnav
  , itemh
  , text'
  , nav'
  ) where

import Data.Text (Text)
import Prelude hiding (flip, repeat)
import Xent
import Xent.Attr (onDraghover, onDropfiles, onDroptext, onDragcompleted, onKeydown, onKeyup, onInvoke, onChange, onState, onRange, onScroll, onOpened, onFailed, onSelect, onSubmit, onToggle, onClose, onBackrequested, onMove, onQuery, onRating, onClick, onExpand, onRefresh, onOpen, onValue, onDate, onResize, onFit, onReorder, w, h, grow, shrink, gap, p, px, py, m, mx, my, ml, mt, mr, mb, padding, margin, items, justify, wrap, fill, alignself, fontsize, fontweight, fontfamily, fg, textwrap, style, icon, enabled, checked, sel, value, tip, a11y, lang, tabstop, tabindex, tabnav, itemh)
import qualified Xent.Attr as A

text' v = A.text v

nav' v = A.nav v
