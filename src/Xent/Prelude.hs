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
  , onThumbstart
  , onThumbend
  , onSelection
  , onPaste
  , onScroll
  , onScrollend
  , onOpened
  , onFailed
  , onSelect
  , onSelectranges
  , onClosed
  , onOpening
  , onClosing
  , onSubmit
  , onOpen
  , onToggle
  , onExpanding
  , onCollapsed
  , onClose
  , onBackrequested
  , onExpand
  , onDisplaychanged
  , onMove
  , onQuery
  , onRating
  , onClick
  , onRefresh
  , onValue
  , onDate
  , onVisiblerange
  , onResize
  , onFit
  , onReorder
  , onOverflowchanging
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
  , selranges
  , value
  , tip
  , a11y
  , lang
  , tabstop
  , tabindex
  , tabnav
  , itemh
  , dl
  , stroke
  , strokewidth
  , stretch
  , text'
  , nav'
  , image'
  ) where

import Data.Text (Text)
import Data.Word (Word64)
import Prelude hiding (flip, repeat)
import Xent
import Xent.Attr (onDraghover, onDropfiles, onDroptext, onDragcompleted, onKeydown, onKeyup, onInvoke, onChange, onState, onRange, onThumbstart, onThumbend, onSelection, onPaste, onScroll, onScrollend, onOpened, onFailed, onSelect, onSelectranges, onClosed, onOpening, onClosing, onSubmit, onOpen, onToggle, onExpanding, onCollapsed, onClose, onBackrequested, onExpand, onDisplaychanged, onMove, onQuery, onRating, onClick, onRefresh, onValue, onDate, onVisiblerange, onResize, onFit, onReorder, onOverflowchanging, w, h, grow, shrink, gap, p, px, py, m, mx, my, ml, mt, mr, mb, padding, margin, items, justify, wrap, fill, alignself, fontsize, fontweight, fontfamily, fg, textwrap, style, icon, enabled, checked, sel, selranges, value, tip, a11y, lang, tabstop, tabindex, tabnav, itemh, dl, stroke, strokewidth, stretch)
import qualified Xent.Attr as A

text' :: A.HasText c => Text -> Attr c msg
text' v = A.text v

nav' :: A.HasNav c => PipsNavVis -> Attr c msg
nav' v = A.nav v

image' :: A.HasImage c => Word64 -> Attr c msg
image' v = A.image v
