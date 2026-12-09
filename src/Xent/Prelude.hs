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
  , onSelectranges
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
  ) where

import Data.Text (Text)
import Prelude hiding (flip, repeat)
import Xent
import Xent.Attr (onDraghover, onDropfiles, onDroptext, onDragcompleted, onKeydown, onKeyup, onInvoke, onChange, onState, onRange, onScroll, onOpened, onFailed, onSelect, onSelectranges, onSubmit, onToggle, onClose, onBackrequested, onMove, onQuery, onRating, onClick, onExpand, onRefresh, onOpen, onValue, onDate, onResize, onFit, onReorder, w, h, grow, shrink, gap, p, px, py, m, mx, my, ml, mt, mr, mb, padding, margin, items, justify, wrap, fill, alignself, fontsize, fontweight, fontfamily, fg, textwrap, style, icon, enabled, checked, sel, selranges, value, tip, a11y, lang, tabstop, tabindex, tabnav, itemh, dl, stroke, strokewidth, stretch)
import qualified Xent.Attr as A

text' :: A.HasText c => Text -> Attr c msg
text' v = A.text v

nav' :: A.HasNav c => PipsNavVis -> Attr c msg
nav' v = A.nav v
