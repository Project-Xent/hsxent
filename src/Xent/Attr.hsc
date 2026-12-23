{-# LANGUAGE NoImplicitPrelude #-}
{-# LANGUAGE TypeFamilies #-}

module Xent.Attr where

#include "xtk/xtk.h"

import qualified Prelude as P
import qualified Data.ByteString as B
import qualified Data.Text as T
import Data.Word (Word32, Word64)
import Xent.Controls hiding (text, image, nav)
import Xent.Runtime

class HasW c where
  w :: P.Float -> Attr c msg
  w v = prop #{const XTK_PROP_WIDTH} (VF32 v)

instance HasW Container

instance HasW TextBlock

instance HasW Button

instance HasW Toggle

instance HasW Checkbox

instance HasW Radio

instance HasW Switch

instance HasW Slider

instance HasW Textbox

instance HasW Scroll

instance HasW Image

instance HasW Progress

instance HasW List

instance HasW Tab

instance HasW Card

instance HasW Divider

instance HasW Canvas

instance HasW Password

instance HasW Number

instance HasW Link

instance HasW Repeat

instance HasW Progressring

instance HasW Badge

instance HasW Tooltip

instance HasW Flyout

instance HasW Menufly

instance HasW Dropdown

instance HasW Split

instance HasW Combo

instance HasW Expander

instance HasW Exphead

instance HasW Expbody

instance HasW Infobar

instance HasW Dialog

instance HasW Dialogbody

instance HasW Menubar

instance HasW Menuitem

instance HasW Nav

instance HasW Navitem

instance HasW Tabs

instance HasW Tabitem

instance HasW Listitem

instance HasW Listbox

instance HasW Gridview

instance HasW Repeater

instance HasW Itemsview

instance HasW Flip

instance HasW Pips

instance HasW Suggest

instance HasW Togglesplit

instance HasW Radiogroup

instance HasW Rating

instance HasW Selector

instance HasW Selectoritem

instance HasW Breadcrumb

instance HasW Crumb

instance HasW Teachtip

instance HasW Tree

instance HasW Treeitem

instance HasW Refresh

instance HasW Avatar

instance HasW Pager

instance HasW Splitview

instance HasW Splitpane

instance HasW Splitbody

instance HasW Titlebar

instance HasW Scrollbar

instance HasW Looping

instance HasW Datepicker

instance HasW Timepicker

instance HasW Calendar

instance HasW Colorpicker

instance HasW Colheader

instance HasW Colitem

instance HasW Commandbar

instance HasW Appbarbutton

instance HasW Appbartoggle

instance HasW Appbarsep

instance HasW Appbarelement

instance HasW Groupheader

instance HasW Navslot

instance HasW Frame

instance HasW Fonticon

instance HasW Rectangle

instance HasW Ellipse

instance HasW Line

instance HasW Polyline

instance HasW Polygon

instance HasW Path

instance HasW Segmented

instance HasW Segitem

instance HasW Settingscard

instance HasW Settingsexpander

class HasH c where
  h :: P.Float -> Attr c msg
  h v = prop #{const XTK_PROP_HEIGHT} (VF32 v)

instance HasH Container

instance HasH TextBlock

instance HasH Button

instance HasH Toggle

instance HasH Checkbox

instance HasH Radio

instance HasH Switch

instance HasH Slider

instance HasH Textbox

instance HasH Scroll

instance HasH Image

instance HasH Progress

instance HasH List

instance HasH Tab

instance HasH Card

instance HasH Divider

instance HasH Canvas

instance HasH Password

instance HasH Number

instance HasH Link

instance HasH Repeat

instance HasH Progressring

instance HasH Badge

instance HasH Tooltip

instance HasH Flyout

instance HasH Menufly

instance HasH Dropdown

instance HasH Split

instance HasH Combo

instance HasH Expander

instance HasH Exphead

instance HasH Expbody

instance HasH Infobar

instance HasH Dialog

instance HasH Dialogbody

instance HasH Menubar

instance HasH Menuitem

instance HasH Nav

instance HasH Navitem

instance HasH Tabs

instance HasH Tabitem

instance HasH Listitem

instance HasH Listbox

instance HasH Gridview

instance HasH Repeater

instance HasH Itemsview

instance HasH Flip

instance HasH Pips

instance HasH Suggest

instance HasH Togglesplit

instance HasH Radiogroup

instance HasH Rating

instance HasH Selector

instance HasH Selectoritem

instance HasH Breadcrumb

instance HasH Crumb

instance HasH Teachtip

instance HasH Tree

instance HasH Treeitem

instance HasH Refresh

instance HasH Avatar

instance HasH Pager

instance HasH Splitview

instance HasH Splitpane

instance HasH Splitbody

instance HasH Titlebar

instance HasH Scrollbar

instance HasH Looping

instance HasH Datepicker

instance HasH Timepicker

instance HasH Calendar

instance HasH Colorpicker

instance HasH Colheader

instance HasH Commandbar

instance HasH Appbarbutton

instance HasH Appbartoggle

instance HasH Appbarsep

instance HasH Appbarelement

instance HasH Groupheader

instance HasH Navslot

instance HasH Frame

instance HasH Fonticon

instance HasH Rectangle

instance HasH Ellipse

instance HasH Line

instance HasH Polyline

instance HasH Polygon

instance HasH Path

instance HasH Segmented

instance HasH Segitem

instance HasH Settingscard

instance HasH Settingsexpander

class HasGrow c where
  grow :: P.Float -> Attr c msg
  grow v = prop #{const XTK_PROP_GROW} (VF32 v)

instance HasGrow Container

instance HasGrow TextBlock

instance HasGrow Button

instance HasGrow Toggle

instance HasGrow Checkbox

instance HasGrow Radio

instance HasGrow Switch

instance HasGrow Slider

instance HasGrow Textbox

instance HasGrow Scroll

instance HasGrow Image

instance HasGrow Progress

instance HasGrow List

instance HasGrow Tab

instance HasGrow Card

instance HasGrow Divider

instance HasGrow Canvas

instance HasGrow Password

instance HasGrow Number

instance HasGrow Link

instance HasGrow Repeat

instance HasGrow Progressring

instance HasGrow Badge

instance HasGrow Tooltip

instance HasGrow Flyout

instance HasGrow Menufly

instance HasGrow Dropdown

instance HasGrow Split

instance HasGrow Combo

instance HasGrow Expander

instance HasGrow Exphead

instance HasGrow Expbody

instance HasGrow Infobar

instance HasGrow Dialog

instance HasGrow Dialogbody

instance HasGrow Menubar

instance HasGrow Menuitem

instance HasGrow Nav

instance HasGrow Navitem

instance HasGrow Tabs

instance HasGrow Tabitem

instance HasGrow Listitem

instance HasGrow Listbox

instance HasGrow Gridview

instance HasGrow Repeater

instance HasGrow Itemsview

instance HasGrow Flip

instance HasGrow Pips

instance HasGrow Suggest

instance HasGrow Togglesplit

instance HasGrow Radiogroup

instance HasGrow Rating

instance HasGrow Selector

instance HasGrow Selectoritem

instance HasGrow Breadcrumb

instance HasGrow Crumb

instance HasGrow Teachtip

instance HasGrow Tree

instance HasGrow Treeitem

instance HasGrow Refresh

instance HasGrow Avatar

instance HasGrow Pager

instance HasGrow Splitview

instance HasGrow Splitpane

instance HasGrow Splitbody

instance HasGrow Titlebar

instance HasGrow Scrollbar

instance HasGrow Looping

instance HasGrow Datepicker

instance HasGrow Timepicker

instance HasGrow Calendar

instance HasGrow Colorpicker

instance HasGrow Colheader

instance HasGrow Commandbar

instance HasGrow Appbarbutton

instance HasGrow Appbartoggle

instance HasGrow Appbarsep

instance HasGrow Appbarelement

instance HasGrow Groupheader

instance HasGrow Navslot

instance HasGrow Frame

instance HasGrow Fonticon

instance HasGrow Rectangle

instance HasGrow Ellipse

instance HasGrow Line

instance HasGrow Polyline

instance HasGrow Polygon

instance HasGrow Path

instance HasGrow Segmented

instance HasGrow Segitem

instance HasGrow Settingscard

instance HasGrow Settingsexpander

class HasShrink c where
  shrink :: P.Float -> Attr c msg
  shrink v = prop #{const XTK_PROP_SHRINK} (VF32 v)

instance HasShrink Container

instance HasShrink Scroll

instance HasShrink Tab

instance HasShrink Card

instance HasShrink Divider

instance HasShrink Canvas

instance HasShrink Badge

instance HasShrink Expbody

instance HasShrink Dialog

instance HasShrink Dialogbody

instance HasShrink Menubar

instance HasShrink Rating

instance HasShrink Teachtip

instance HasShrink Avatar

instance HasShrink Pager

instance HasShrink Splitview

instance HasShrink Splitpane

instance HasShrink Splitbody

instance HasShrink Titlebar

instance HasShrink Colheader

instance HasShrink Groupheader

instance HasShrink Navslot

instance HasShrink Frame

class HasAlignself c where
  alignself :: FlexAlign -> Attr c msg
  alignself v = prop #{const XTK_PROP_ALIGN_SELF} (VEnum (toC v))

instance HasAlignself Container

instance HasAlignself TextBlock

instance HasAlignself Button

instance HasAlignself Toggle

instance HasAlignself Checkbox

instance HasAlignself Radio

instance HasAlignself Switch

instance HasAlignself Slider

instance HasAlignself Textbox

instance HasAlignself Scroll

instance HasAlignself Image

instance HasAlignself Progress

instance HasAlignself List

instance HasAlignself Tab

instance HasAlignself Card

instance HasAlignself Divider

instance HasAlignself Canvas

instance HasAlignself Password

instance HasAlignself Number

instance HasAlignself Link

instance HasAlignself Repeat

instance HasAlignself Progressring

instance HasAlignself Badge

instance HasAlignself Tooltip

instance HasAlignself Flyout

instance HasAlignself Menufly

instance HasAlignself Dropdown

instance HasAlignself Split

instance HasAlignself Combo

instance HasAlignself Expander

instance HasAlignself Exphead

instance HasAlignself Expbody

instance HasAlignself Infobar

instance HasAlignself Dialog

instance HasAlignself Dialogbody

instance HasAlignself Menubar

instance HasAlignself Menuitem

instance HasAlignself Nav

instance HasAlignself Navitem

instance HasAlignself Tabs

instance HasAlignself Tabitem

instance HasAlignself Listitem

instance HasAlignself Listbox

instance HasAlignself Gridview

instance HasAlignself Repeater

instance HasAlignself Itemsview

instance HasAlignself Flip

instance HasAlignself Pips

instance HasAlignself Suggest

instance HasAlignself Togglesplit

instance HasAlignself Radiogroup

instance HasAlignself Rating

instance HasAlignself Selector

instance HasAlignself Selectoritem

instance HasAlignself Breadcrumb

instance HasAlignself Crumb

instance HasAlignself Teachtip

instance HasAlignself Tree

instance HasAlignself Treeitem

instance HasAlignself Refresh

instance HasAlignself Avatar

instance HasAlignself Pager

instance HasAlignself Splitview

instance HasAlignself Splitpane

instance HasAlignself Splitbody

instance HasAlignself Titlebar

instance HasAlignself Scrollbar

instance HasAlignself Looping

instance HasAlignself Datepicker

instance HasAlignself Timepicker

instance HasAlignself Calendar

instance HasAlignself Colorpicker

instance HasAlignself Colheader

instance HasAlignself Commandbar

instance HasAlignself Appbarbutton

instance HasAlignself Appbartoggle

instance HasAlignself Appbarsep

instance HasAlignself Appbarelement

instance HasAlignself Groupheader

instance HasAlignself Navslot

instance HasAlignself Frame

instance HasAlignself Fonticon

instance HasAlignself Rectangle

instance HasAlignself Ellipse

instance HasAlignself Line

instance HasAlignself Polyline

instance HasAlignself Polygon

instance HasAlignself Path

instance HasAlignself Segmented

instance HasAlignself Segitem

instance HasAlignself Settingscard

instance HasAlignself Settingsexpander

class HasMl c where
  ml :: P.Float -> Attr c msg
  ml v = prop #{const XTK_PROP_MARGIN_LEFT} (VF32 v)

instance HasMl Container

instance HasMl TextBlock

instance HasMl Button

instance HasMl Toggle

instance HasMl Checkbox

instance HasMl Radio

instance HasMl Switch

instance HasMl Slider

instance HasMl Textbox

instance HasMl Scroll

instance HasMl Image

instance HasMl Progress

instance HasMl List

instance HasMl Tab

instance HasMl Card

instance HasMl Divider

instance HasMl Canvas

instance HasMl Password

instance HasMl Number

instance HasMl Link

instance HasMl Repeat

instance HasMl Progressring

instance HasMl Badge

instance HasMl Tooltip

instance HasMl Flyout

instance HasMl Menufly

instance HasMl Dropdown

instance HasMl Split

instance HasMl Combo

instance HasMl Expander

instance HasMl Exphead

instance HasMl Expbody

instance HasMl Infobar

instance HasMl Dialog

instance HasMl Dialogbody

instance HasMl Menubar

instance HasMl Menuitem

instance HasMl Nav

instance HasMl Navitem

instance HasMl Tabs

instance HasMl Tabitem

instance HasMl Listitem

instance HasMl Listbox

instance HasMl Gridview

instance HasMl Repeater

instance HasMl Itemsview

instance HasMl Flip

instance HasMl Pips

instance HasMl Suggest

instance HasMl Togglesplit

instance HasMl Radiogroup

instance HasMl Rating

instance HasMl Selector

instance HasMl Selectoritem

instance HasMl Breadcrumb

instance HasMl Crumb

instance HasMl Teachtip

instance HasMl Tree

instance HasMl Treeitem

instance HasMl Refresh

instance HasMl Avatar

instance HasMl Pager

instance HasMl Splitview

instance HasMl Splitpane

instance HasMl Splitbody

instance HasMl Titlebar

instance HasMl Scrollbar

instance HasMl Looping

instance HasMl Datepicker

instance HasMl Timepicker

instance HasMl Calendar

instance HasMl Colorpicker

instance HasMl Colheader

instance HasMl Commandbar

instance HasMl Appbarbutton

instance HasMl Appbartoggle

instance HasMl Appbarsep

instance HasMl Appbarelement

instance HasMl Groupheader

instance HasMl Fonticon

instance HasMl Rectangle

instance HasMl Ellipse

instance HasMl Line

instance HasMl Polyline

instance HasMl Polygon

instance HasMl Path

instance HasMl Segmented

instance HasMl Segitem

instance HasMl Settingscard

instance HasMl Settingsexpander

class HasMt c where
  mt :: P.Float -> Attr c msg
  mt v = prop #{const XTK_PROP_MARGIN_TOP} (VF32 v)

instance HasMt Container

instance HasMt TextBlock

instance HasMt Button

instance HasMt Toggle

instance HasMt Checkbox

instance HasMt Radio

instance HasMt Switch

instance HasMt Slider

instance HasMt Textbox

instance HasMt Scroll

instance HasMt Image

instance HasMt Progress

instance HasMt List

instance HasMt Tab

instance HasMt Card

instance HasMt Divider

instance HasMt Canvas

instance HasMt Password

instance HasMt Number

instance HasMt Link

instance HasMt Repeat

instance HasMt Progressring

instance HasMt Badge

instance HasMt Tooltip

instance HasMt Flyout

instance HasMt Menufly

instance HasMt Dropdown

instance HasMt Split

instance HasMt Combo

instance HasMt Expander

instance HasMt Exphead

instance HasMt Expbody

instance HasMt Infobar

instance HasMt Dialog

instance HasMt Dialogbody

instance HasMt Menubar

instance HasMt Menuitem

instance HasMt Nav

instance HasMt Navitem

instance HasMt Tabs

instance HasMt Tabitem

instance HasMt Listitem

instance HasMt Listbox

instance HasMt Gridview

instance HasMt Repeater

instance HasMt Itemsview

instance HasMt Flip

instance HasMt Pips

instance HasMt Suggest

instance HasMt Togglesplit

instance HasMt Radiogroup

instance HasMt Rating

instance HasMt Selector

instance HasMt Selectoritem

instance HasMt Breadcrumb

instance HasMt Crumb

instance HasMt Teachtip

instance HasMt Tree

instance HasMt Treeitem

instance HasMt Refresh

instance HasMt Avatar

instance HasMt Pager

instance HasMt Splitview

instance HasMt Splitpane

instance HasMt Splitbody

instance HasMt Titlebar

instance HasMt Scrollbar

instance HasMt Looping

instance HasMt Datepicker

instance HasMt Timepicker

instance HasMt Calendar

instance HasMt Colorpicker

instance HasMt Colheader

instance HasMt Commandbar

instance HasMt Appbarbutton

instance HasMt Appbartoggle

instance HasMt Appbarsep

instance HasMt Appbarelement

instance HasMt Groupheader

instance HasMt Fonticon

instance HasMt Rectangle

instance HasMt Ellipse

instance HasMt Line

instance HasMt Polyline

instance HasMt Polygon

instance HasMt Path

instance HasMt Segmented

instance HasMt Segitem

instance HasMt Settingscard

instance HasMt Settingsexpander

class HasMr c where
  mr :: P.Float -> Attr c msg
  mr v = prop #{const XTK_PROP_MARGIN_RIGHT} (VF32 v)

instance HasMr Container

instance HasMr TextBlock

instance HasMr Button

instance HasMr Toggle

instance HasMr Checkbox

instance HasMr Radio

instance HasMr Switch

instance HasMr Slider

instance HasMr Textbox

instance HasMr Scroll

instance HasMr Image

instance HasMr Progress

instance HasMr List

instance HasMr Tab

instance HasMr Card

instance HasMr Divider

instance HasMr Canvas

instance HasMr Password

instance HasMr Number

instance HasMr Link

instance HasMr Repeat

instance HasMr Progressring

instance HasMr Badge

instance HasMr Tooltip

instance HasMr Flyout

instance HasMr Menufly

instance HasMr Dropdown

instance HasMr Split

instance HasMr Combo

instance HasMr Expander

instance HasMr Exphead

instance HasMr Expbody

instance HasMr Infobar

instance HasMr Dialog

instance HasMr Dialogbody

instance HasMr Menubar

instance HasMr Menuitem

instance HasMr Nav

instance HasMr Navitem

instance HasMr Tabs

instance HasMr Tabitem

instance HasMr Listitem

instance HasMr Listbox

instance HasMr Gridview

instance HasMr Repeater

instance HasMr Itemsview

instance HasMr Flip

instance HasMr Pips

instance HasMr Suggest

instance HasMr Togglesplit

instance HasMr Radiogroup

instance HasMr Rating

instance HasMr Selector

instance HasMr Selectoritem

instance HasMr Breadcrumb

instance HasMr Crumb

instance HasMr Teachtip

instance HasMr Tree

instance HasMr Treeitem

instance HasMr Refresh

instance HasMr Avatar

instance HasMr Pager

instance HasMr Splitview

instance HasMr Splitpane

instance HasMr Splitbody

instance HasMr Titlebar

instance HasMr Scrollbar

instance HasMr Looping

instance HasMr Datepicker

instance HasMr Timepicker

instance HasMr Calendar

instance HasMr Colorpicker

instance HasMr Colheader

instance HasMr Commandbar

instance HasMr Appbarbutton

instance HasMr Appbartoggle

instance HasMr Appbarsep

instance HasMr Appbarelement

instance HasMr Groupheader

instance HasMr Fonticon

instance HasMr Rectangle

instance HasMr Ellipse

instance HasMr Line

instance HasMr Polyline

instance HasMr Polygon

instance HasMr Path

instance HasMr Segmented

instance HasMr Segitem

instance HasMr Settingscard

instance HasMr Settingsexpander

class HasMb c where
  mb :: P.Float -> Attr c msg
  mb v = prop #{const XTK_PROP_MARGIN_BOTTOM} (VF32 v)

instance HasMb Container

instance HasMb TextBlock

instance HasMb Button

instance HasMb Toggle

instance HasMb Checkbox

instance HasMb Radio

instance HasMb Switch

instance HasMb Slider

instance HasMb Textbox

instance HasMb Scroll

instance HasMb Image

instance HasMb Progress

instance HasMb List

instance HasMb Tab

instance HasMb Card

instance HasMb Divider

instance HasMb Canvas

instance HasMb Password

instance HasMb Number

instance HasMb Link

instance HasMb Repeat

instance HasMb Progressring

instance HasMb Badge

instance HasMb Tooltip

instance HasMb Flyout

instance HasMb Menufly

instance HasMb Dropdown

instance HasMb Split

instance HasMb Combo

instance HasMb Expander

instance HasMb Exphead

instance HasMb Expbody

instance HasMb Infobar

instance HasMb Dialog

instance HasMb Dialogbody

instance HasMb Menubar

instance HasMb Menuitem

instance HasMb Nav

instance HasMb Navitem

instance HasMb Tabs

instance HasMb Tabitem

instance HasMb Listitem

instance HasMb Listbox

instance HasMb Gridview

instance HasMb Repeater

instance HasMb Itemsview

instance HasMb Flip

instance HasMb Pips

instance HasMb Suggest

instance HasMb Togglesplit

instance HasMb Radiogroup

instance HasMb Rating

instance HasMb Selector

instance HasMb Selectoritem

instance HasMb Breadcrumb

instance HasMb Crumb

instance HasMb Teachtip

instance HasMb Tree

instance HasMb Treeitem

instance HasMb Refresh

instance HasMb Avatar

instance HasMb Pager

instance HasMb Splitview

instance HasMb Splitpane

instance HasMb Splitbody

instance HasMb Titlebar

instance HasMb Scrollbar

instance HasMb Looping

instance HasMb Datepicker

instance HasMb Timepicker

instance HasMb Calendar

instance HasMb Colorpicker

instance HasMb Colheader

instance HasMb Commandbar

instance HasMb Appbarbutton

instance HasMb Appbartoggle

instance HasMb Appbarsep

instance HasMb Appbarelement

instance HasMb Groupheader

instance HasMb Fonticon

instance HasMb Rectangle

instance HasMb Ellipse

instance HasMb Line

instance HasMb Polyline

instance HasMb Polygon

instance HasMb Path

instance HasMb Segmented

instance HasMb Segitem

instance HasMb Settingscard

instance HasMb Settingsexpander

class HasTip c where
  tip :: T.Text -> Attr c msg
  tip v = prop #{const XTK_PROP_TOOLTIP} (VStr v)

instance HasTip Container

instance HasTip TextBlock

instance HasTip Button

instance HasTip Toggle

instance HasTip Checkbox

instance HasTip Radio

instance HasTip Switch

instance HasTip Slider

instance HasTip Textbox

instance HasTip Scroll

instance HasTip Image

instance HasTip Progress

instance HasTip List

instance HasTip Tab

instance HasTip Card

instance HasTip Divider

instance HasTip Canvas

instance HasTip Password

instance HasTip Number

instance HasTip Link

instance HasTip Repeat

instance HasTip Progressring

instance HasTip Badge

instance HasTip Tooltip

instance HasTip Flyout

instance HasTip Menufly

instance HasTip Dropdown

instance HasTip Split

instance HasTip Combo

instance HasTip Expander

instance HasTip Exphead

instance HasTip Expbody

instance HasTip Infobar

instance HasTip Dialog

instance HasTip Dialogbody

instance HasTip Menubar

instance HasTip Menuitem

instance HasTip Nav

instance HasTip Navitem

instance HasTip Tabs

instance HasTip Tabitem

instance HasTip Listitem

instance HasTip Listbox

instance HasTip Gridview

instance HasTip Repeater

instance HasTip Itemsview

instance HasTip Flip

instance HasTip Pips

instance HasTip Suggest

instance HasTip Togglesplit

instance HasTip Radiogroup

instance HasTip Rating

instance HasTip Selector

instance HasTip Selectoritem

instance HasTip Breadcrumb

instance HasTip Crumb

instance HasTip Teachtip

instance HasTip Tree

instance HasTip Treeitem

instance HasTip Refresh

instance HasTip Avatar

instance HasTip Pager

instance HasTip Splitview

instance HasTip Splitpane

instance HasTip Splitbody

instance HasTip Titlebar

instance HasTip Scrollbar

instance HasTip Looping

instance HasTip Datepicker

instance HasTip Timepicker

instance HasTip Calendar

instance HasTip Colorpicker

instance HasTip Colheader

instance HasTip Colitem

instance HasTip Commandbar

instance HasTip Appbarbutton

instance HasTip Appbartoggle

instance HasTip Appbarsep

instance HasTip Appbarelement

instance HasTip Groupheader

instance HasTip Fonticon

instance HasTip Rectangle

instance HasTip Ellipse

instance HasTip Line

instance HasTip Polyline

instance HasTip Polygon

instance HasTip Path

instance HasTip Segmented

instance HasTip Segitem

instance HasTip Settingscard

instance HasTip Settingsexpander

class HasLang c where
  lang :: T.Text -> Attr c msg
  lang v = prop #{const XTK_PROP_LANG} (VStr v)

instance HasLang Container

instance HasLang TextBlock

instance HasLang Button

instance HasLang Toggle

instance HasLang Checkbox

instance HasLang Radio

instance HasLang Switch

instance HasLang Slider

instance HasLang Textbox

instance HasLang Scroll

instance HasLang Image

instance HasLang Progress

instance HasLang List

instance HasLang Tab

instance HasLang Card

instance HasLang Divider

instance HasLang Canvas

instance HasLang Password

instance HasLang Number

instance HasLang Link

instance HasLang Repeat

instance HasLang Progressring

instance HasLang Badge

instance HasLang Tooltip

instance HasLang Flyout

instance HasLang Menufly

instance HasLang Dropdown

instance HasLang Split

instance HasLang Combo

instance HasLang Expander

instance HasLang Exphead

instance HasLang Expbody

instance HasLang Infobar

instance HasLang Dialog

instance HasLang Dialogbody

instance HasLang Menubar

instance HasLang Menuitem

instance HasLang Nav

instance HasLang Navitem

instance HasLang Tabs

instance HasLang Tabitem

instance HasLang Listitem

instance HasLang Listbox

instance HasLang Gridview

instance HasLang Repeater

instance HasLang Itemsview

instance HasLang Flip

instance HasLang Pips

instance HasLang Suggest

instance HasLang Togglesplit

instance HasLang Radiogroup

instance HasLang Rating

instance HasLang Selector

instance HasLang Selectoritem

instance HasLang Breadcrumb

instance HasLang Crumb

instance HasLang Teachtip

instance HasLang Tree

instance HasLang Treeitem

instance HasLang Refresh

instance HasLang Avatar

instance HasLang Pager

instance HasLang Splitview

instance HasLang Splitpane

instance HasLang Splitbody

instance HasLang Titlebar

instance HasLang Scrollbar

instance HasLang Looping

instance HasLang Datepicker

instance HasLang Timepicker

instance HasLang Calendar

instance HasLang Colorpicker

instance HasLang Colheader

instance HasLang Colitem

instance HasLang Commandbar

instance HasLang Appbarbutton

instance HasLang Appbartoggle

instance HasLang Appbarsep

instance HasLang Appbarelement

instance HasLang Groupheader

instance HasLang Fonticon

instance HasLang Rectangle

instance HasLang Ellipse

instance HasLang Line

instance HasLang Polyline

instance HasLang Polygon

instance HasLang Path

instance HasLang Segmented

instance HasLang Segitem

instance HasLang Settingscard

instance HasLang Settingsexpander

class HasDir c where
  dir :: StackDirection -> Attr c msg
  dir v = prop #{const XTK_PROP_ORIENTATION} (VEnum (toC v))

instance HasDir Container

instance HasDir Slider

instance HasDir Scroll

instance HasDir Card

instance HasDir Expbody

instance HasDir Dialogbody

instance HasDir Flip

instance HasDir Pips

instance HasDir Splitview

instance HasDir Splitpane

instance HasDir Splitbody

instance HasDir Scrollbar

instance HasDir Segmented

class HasItems c where
  type ItemsV c
  items :: ItemsV c -> Attr c msg

instance HasItems Container where
  type ItemsV Container = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Scroll where
  type ItemsV Scroll = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Card where
  type ItemsV Card = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Combo where
  type ItemsV Combo = [T.Text]
  items v = model (MStrings v)

instance HasItems Expbody where
  type ItemsV Expbody = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Dialogbody where
  type ItemsV Dialogbody = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Nav where
  type ItemsV Nav = [NavItem NavKind BadgeMode]
  items v = navItems [navItemC toC toC i | i <- v]

instance HasItems Tabs where
  type ItemsV Tabs = [TabPage]
  items v = model (MTabs v)

instance HasItems Suggest where
  type ItemsV Suggest = [T.Text]
  items v = model (MStrings v)

instance HasItems Selector where
  type ItemsV Selector = [(P.Maybe T.Text, T.Text, P.Bool)]
  items v = model (MSelector v)

instance HasItems Breadcrumb where
  type ItemsV Breadcrumb = [T.Text]
  items v = model (MStrings v)

instance HasItems Tree where
  type ItemsV Tree = [TreeNode]
  items v = model (MTree v)

instance HasItems Splitpane where
  type ItemsV Splitpane = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Splitbody where
  type ItemsV Splitbody = FlexAlign
  items v = prop #{const XTK_PROP_ALIGN_ITEMS} (VEnum (toC v))

instance HasItems Looping where
  type ItemsV Looping = [T.Text]
  items v = model (MStrings v)

instance HasItems Segmented where
  type ItemsV Segmented = [Segment]
  items v = model (MSegments v)

class HasJustify c where
  justify :: FlexJustify -> Attr c msg
  justify v = prop #{const XTK_PROP_JUSTIFY_CONTENT} (VEnum (toC v))

instance HasJustify Container

instance HasJustify Scroll

instance HasJustify Card

instance HasJustify Expbody

instance HasJustify Dialogbody

instance HasJustify Splitpane

instance HasJustify Splitbody

class HasGap c where
  gap :: P.Float -> Attr c msg
  gap v = prop #{const XTK_PROP_GAP} (VF32 v)

instance HasGap Container

instance HasGap Scroll

instance HasGap Card

instance HasGap Expbody

instance HasGap Dialogbody

instance HasGap Itemsview

instance HasGap Splitview

instance HasGap Splitpane

instance HasGap Splitbody

class HasPl c where
  pl :: P.Float -> Attr c msg
  pl v = prop #{const XTK_PROP_PADDING_LEFT} (VF32 v)

instance HasPl Container

instance HasPl Scroll

instance HasPl Progress

instance HasPl Card

instance HasPl Expbody

instance HasPl Dialogbody

instance HasPl Splitview

instance HasPl Splitpane

instance HasPl Splitbody

instance HasPl Colitem

instance HasPl Appbarelement

class HasPt c where
  pt :: P.Float -> Attr c msg
  pt v = prop #{const XTK_PROP_PADDING_TOP} (VF32 v)

instance HasPt Container

instance HasPt Scroll

instance HasPt Progress

instance HasPt Card

instance HasPt Expbody

instance HasPt Dialogbody

instance HasPt Splitview

instance HasPt Splitpane

instance HasPt Splitbody

instance HasPt Colitem

instance HasPt Appbarelement

class HasPr c where
  pr :: P.Float -> Attr c msg
  pr v = prop #{const XTK_PROP_PADDING_RIGHT} (VF32 v)

instance HasPr Container

instance HasPr Scroll

instance HasPr Progress

instance HasPr Card

instance HasPr Expbody

instance HasPr Dialogbody

instance HasPr Splitview

instance HasPr Splitpane

instance HasPr Splitbody

instance HasPr Colitem

instance HasPr Appbarelement

class HasPb c where
  pb :: P.Float -> Attr c msg
  pb v = prop #{const XTK_PROP_PADDING_BOTTOM} (VF32 v)

instance HasPb Container

instance HasPb Scroll

instance HasPb Progress

instance HasPb Card

instance HasPb Expbody

instance HasPb Dialogbody

instance HasPb Splitview

instance HasPb Splitpane

instance HasPb Splitbody

instance HasPb Colitem

instance HasPb Appbarelement

class HasFill c where
  type FillV c
  fill :: FillV c -> Attr c msg

instance HasFill Container where
  type FillV Container = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Scroll where
  type FillV Scroll = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Card where
  type FillV Card = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Expbody where
  type FillV Expbody = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Dialogbody where
  type FillV Dialogbody = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Splitview where
  type FillV Splitview = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Splitpane where
  type FillV Splitpane = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Splitbody where
  type FillV Splitbody = P.Bool
  fill v = prop #{const XTK_PROP_FILL} (VBool v)

instance HasFill Rectangle where
  type FillV Rectangle = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

instance HasFill Ellipse where
  type FillV Ellipse = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

instance HasFill Line where
  type FillV Line = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

instance HasFill Polyline where
  type FillV Polyline = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

instance HasFill Polygon where
  type FillV Polygon = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

instance HasFill Path where
  type FillV Path = Word32
  fill v = prop #{const XTK_PROP_SHAPE_FILL} (VColor v)

class HasFitw c where
  fitw :: P.Bool -> Attr c msg
  fitw v = prop #{const XTK_PROP_FIT_WIDTH} (VBool v)

instance HasFitw Container

instance HasFitw Scroll

instance HasFitw Card

instance HasFitw Expbody

instance HasFitw Dialogbody

instance HasFitw Splitpane

instance HasFitw Splitbody

class HasFith c where
  fith :: P.Bool -> Attr c msg
  fith v = prop #{const XTK_PROP_FIT_HEIGHT} (VBool v)

instance HasFith Container

instance HasFith Scroll

instance HasFith Card

instance HasFith Expbody

instance HasFith Dialogbody

instance HasFith Splitpane

instance HasFith Splitbody

class HasWrap c where
  type WrapV c
  wrap :: WrapV c -> Attr c msg

instance HasWrap Container where
  type WrapV Container = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Scroll where
  type WrapV Scroll = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Card where
  type WrapV Card = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Expbody where
  type WrapV Expbody = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Dialogbody where
  type WrapV Dialogbody = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Pips where
  type WrapV Pips = PipsWrap
  wrap v = prop #{const XTK_PROP_WRAP_MODE} (VEnum (toC v))

instance HasWrap Splitpane where
  type WrapV Splitpane = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Splitbody where
  type WrapV Splitbody = FlexWrap
  wrap v = prop #{const XTK_PROP_WRAP} (VEnum (toC v))

instance HasWrap Looping where
  type WrapV Looping = P.Bool
  wrap v = prop #{const XTK_PROP_SHOULD_LOOP} (VBool v)

class HasDrop c where
  drop :: DropOperation -> Attr c msg
  drop v = prop #{const XTK_PROP_DROP_OPERATION} (VEnum (toC v))

instance HasDrop Container

instance HasDrop Card

instance HasDrop Expbody

instance HasDrop Dialogbody

instance HasDrop Splitpane

instance HasDrop Splitbody

class HasDragtext c where
  dragtext :: T.Text -> Attr c msg
  dragtext v = prop #{const XTK_PROP_DRAG_TEXT} (VStr v)

instance HasDragtext Container

instance HasDragtext Card

instance HasDragtext Expbody

instance HasDragtext Dialogbody

instance HasDragtext Splitpane

instance HasDragtext Splitbody

class HasDragfiles c where
  dragfiles :: T.Text -> Attr c msg
  dragfiles v = prop #{const XTK_PROP_DRAG_FILES} (VStr v)

instance HasDragfiles Container

instance HasDragfiles Card

instance HasDragfiles Expbody

instance HasDragfiles Dialogbody

instance HasDragfiles Splitpane

instance HasDragfiles Splitbody

class HasFlow c where
  flow :: Direction -> Attr c msg
  flow v = prop #{const XTK_PROP_FLOW_DIRECTION} (VEnum (toC v))

instance HasFlow Container

instance HasFlow Card

instance HasFlow Expbody

instance HasFlow Dialogbody

instance HasFlow Splitpane

instance HasFlow Splitbody

class HasTabstop c where
  tabstop :: P.Bool -> Attr c msg
  tabstop v = prop #{const XTK_PROP_TAB_STOP} (VBool v)

instance HasTabstop Container

instance HasTabstop TextBlock

instance HasTabstop Button

instance HasTabstop Toggle

instance HasTabstop Checkbox

instance HasTabstop Radio

instance HasTabstop Switch

instance HasTabstop Slider

instance HasTabstop Textbox

instance HasTabstop Scroll

instance HasTabstop Image

instance HasTabstop Progress

instance HasTabstop List

instance HasTabstop Tab

instance HasTabstop Card

instance HasTabstop Divider

instance HasTabstop Canvas

instance HasTabstop Password

instance HasTabstop Number

instance HasTabstop Link

instance HasTabstop Repeat

instance HasTabstop Progressring

instance HasTabstop Badge

instance HasTabstop Tooltip

instance HasTabstop Flyout

instance HasTabstop Menufly

instance HasTabstop Dropdown

instance HasTabstop Split

instance HasTabstop Combo

instance HasTabstop Expander

instance HasTabstop Exphead

instance HasTabstop Expbody

instance HasTabstop Infobar

instance HasTabstop Dialog

instance HasTabstop Dialogbody

instance HasTabstop Menubar

instance HasTabstop Menuitem

instance HasTabstop Nav

instance HasTabstop Navitem

instance HasTabstop Tabs

instance HasTabstop Tabitem

instance HasTabstop Listitem

instance HasTabstop Listbox

instance HasTabstop Gridview

instance HasTabstop Repeater

instance HasTabstop Itemsview

instance HasTabstop Flip

instance HasTabstop Pips

instance HasTabstop Suggest

instance HasTabstop Togglesplit

instance HasTabstop Radiogroup

instance HasTabstop Rating

instance HasTabstop Selector

instance HasTabstop Selectoritem

instance HasTabstop Breadcrumb

instance HasTabstop Crumb

instance HasTabstop Teachtip

instance HasTabstop Tree

instance HasTabstop Treeitem

instance HasTabstop Refresh

instance HasTabstop Avatar

instance HasTabstop Pager

instance HasTabstop Splitview

instance HasTabstop Splitpane

instance HasTabstop Splitbody

instance HasTabstop Titlebar

instance HasTabstop Scrollbar

instance HasTabstop Looping

instance HasTabstop Datepicker

instance HasTabstop Timepicker

instance HasTabstop Calendar

instance HasTabstop Colorpicker

instance HasTabstop Colheader

instance HasTabstop Colitem

instance HasTabstop Commandbar

instance HasTabstop Appbarbutton

instance HasTabstop Appbartoggle

instance HasTabstop Appbarsep

instance HasTabstop Appbarelement

instance HasTabstop Groupheader

instance HasTabstop Navslot

instance HasTabstop Frame

instance HasTabstop Fonticon

instance HasTabstop Rectangle

instance HasTabstop Ellipse

instance HasTabstop Line

instance HasTabstop Polyline

instance HasTabstop Polygon

instance HasTabstop Path

instance HasTabstop Segmented

instance HasTabstop Segitem

instance HasTabstop Settingscard

instance HasTabstop Settingsexpander

class HasTabindex c where
  tabindex :: P.Int -> Attr c msg
  tabindex v = prop #{const XTK_PROP_TAB_INDEX} (VI32 (P.fromIntegral v))

instance HasTabindex Container

instance HasTabindex TextBlock

instance HasTabindex Button

instance HasTabindex Toggle

instance HasTabindex Checkbox

instance HasTabindex Radio

instance HasTabindex Switch

instance HasTabindex Slider

instance HasTabindex Textbox

instance HasTabindex Scroll

instance HasTabindex Image

instance HasTabindex Progress

instance HasTabindex List

instance HasTabindex Tab

instance HasTabindex Card

instance HasTabindex Divider

instance HasTabindex Canvas

instance HasTabindex Password

instance HasTabindex Number

instance HasTabindex Link

instance HasTabindex Repeat

instance HasTabindex Progressring

instance HasTabindex Badge

instance HasTabindex Tooltip

instance HasTabindex Flyout

instance HasTabindex Menufly

instance HasTabindex Dropdown

instance HasTabindex Split

instance HasTabindex Combo

instance HasTabindex Expander

instance HasTabindex Exphead

instance HasTabindex Expbody

instance HasTabindex Infobar

instance HasTabindex Dialog

instance HasTabindex Dialogbody

instance HasTabindex Menubar

instance HasTabindex Menuitem

instance HasTabindex Nav

instance HasTabindex Navitem

instance HasTabindex Tabs

instance HasTabindex Tabitem

instance HasTabindex Listitem

instance HasTabindex Listbox

instance HasTabindex Gridview

instance HasTabindex Repeater

instance HasTabindex Itemsview

instance HasTabindex Flip

instance HasTabindex Pips

instance HasTabindex Suggest

instance HasTabindex Togglesplit

instance HasTabindex Radiogroup

instance HasTabindex Rating

instance HasTabindex Selector

instance HasTabindex Selectoritem

instance HasTabindex Breadcrumb

instance HasTabindex Crumb

instance HasTabindex Teachtip

instance HasTabindex Tree

instance HasTabindex Treeitem

instance HasTabindex Refresh

instance HasTabindex Avatar

instance HasTabindex Pager

instance HasTabindex Splitview

instance HasTabindex Splitpane

instance HasTabindex Splitbody

instance HasTabindex Titlebar

instance HasTabindex Scrollbar

instance HasTabindex Looping

instance HasTabindex Datepicker

instance HasTabindex Timepicker

instance HasTabindex Calendar

instance HasTabindex Colorpicker

instance HasTabindex Colheader

instance HasTabindex Colitem

instance HasTabindex Commandbar

instance HasTabindex Appbarbutton

instance HasTabindex Appbartoggle

instance HasTabindex Appbarsep

instance HasTabindex Appbarelement

instance HasTabindex Groupheader

instance HasTabindex Navslot

instance HasTabindex Frame

instance HasTabindex Fonticon

instance HasTabindex Rectangle

instance HasTabindex Ellipse

instance HasTabindex Line

instance HasTabindex Polyline

instance HasTabindex Polygon

instance HasTabindex Path

instance HasTabindex Segmented

instance HasTabindex Segitem

instance HasTabindex Settingscard

instance HasTabindex Settingsexpander

class HasTabnav c where
  tabnav :: TabNav -> Attr c msg
  tabnav v = prop #{const XTK_PROP_TAB_NAV} (VEnum (toC v))

instance HasTabnav Container

instance HasTabnav TextBlock

instance HasTabnav Button

instance HasTabnav Toggle

instance HasTabnav Checkbox

instance HasTabnav Radio

instance HasTabnav Switch

instance HasTabnav Slider

instance HasTabnav Textbox

instance HasTabnav Scroll

instance HasTabnav Image

instance HasTabnav Progress

instance HasTabnav List

instance HasTabnav Tab

instance HasTabnav Card

instance HasTabnav Divider

instance HasTabnav Canvas

instance HasTabnav Password

instance HasTabnav Number

instance HasTabnav Link

instance HasTabnav Repeat

instance HasTabnav Progressring

instance HasTabnav Badge

instance HasTabnav Tooltip

instance HasTabnav Flyout

instance HasTabnav Menufly

instance HasTabnav Dropdown

instance HasTabnav Split

instance HasTabnav Combo

instance HasTabnav Expander

instance HasTabnav Exphead

instance HasTabnav Expbody

instance HasTabnav Infobar

instance HasTabnav Dialog

instance HasTabnav Dialogbody

instance HasTabnav Menubar

instance HasTabnav Menuitem

instance HasTabnav Nav

instance HasTabnav Navitem

instance HasTabnav Tabs

instance HasTabnav Tabitem

instance HasTabnav Listitem

instance HasTabnav Listbox

instance HasTabnav Gridview

instance HasTabnav Repeater

instance HasTabnav Itemsview

instance HasTabnav Flip

instance HasTabnav Pips

instance HasTabnav Suggest

instance HasTabnav Togglesplit

instance HasTabnav Radiogroup

instance HasTabnav Rating

instance HasTabnav Selector

instance HasTabnav Selectoritem

instance HasTabnav Breadcrumb

instance HasTabnav Crumb

instance HasTabnav Teachtip

instance HasTabnav Tree

instance HasTabnav Treeitem

instance HasTabnav Refresh

instance HasTabnav Avatar

instance HasTabnav Pager

instance HasTabnav Splitview

instance HasTabnav Splitpane

instance HasTabnav Splitbody

instance HasTabnav Titlebar

instance HasTabnav Scrollbar

instance HasTabnav Looping

instance HasTabnav Datepicker

instance HasTabnav Timepicker

instance HasTabnav Calendar

instance HasTabnav Colorpicker

instance HasTabnav Colheader

instance HasTabnav Colitem

instance HasTabnav Commandbar

instance HasTabnav Appbarbutton

instance HasTabnav Appbartoggle

instance HasTabnav Appbarsep

instance HasTabnav Appbarelement

instance HasTabnav Groupheader

instance HasTabnav Navslot

instance HasTabnav Frame

instance HasTabnav Fonticon

instance HasTabnav Rectangle

instance HasTabnav Ellipse

instance HasTabnav Line

instance HasTabnav Polyline

instance HasTabnav Polygon

instance HasTabnav Path

instance HasTabnav Segmented

instance HasTabnav Segitem

instance HasTabnav Settingscard

instance HasTabnav Settingsexpander

class HasP c where
  p :: P.Float -> Attr c msg
  p v = props [(#{const XTK_PROP_PADDING_LEFT}, VF32 v), (#{const XTK_PROP_PADDING_TOP}, VF32 v), (#{const XTK_PROP_PADDING_RIGHT}, VF32 v), (#{const XTK_PROP_PADDING_BOTTOM}, VF32 v)]

instance HasP Container

instance HasP Scroll

instance HasP Progress

instance HasP Card

instance HasP Expbody

instance HasP Dialogbody

instance HasP Splitview

instance HasP Splitpane

instance HasP Splitbody

instance HasP Colitem

instance HasP Appbarelement

class HasPx c where
  px :: P.Float -> Attr c msg
  px v = props [(#{const XTK_PROP_PADDING_LEFT}, VF32 v), (#{const XTK_PROP_PADDING_RIGHT}, VF32 v)]

instance HasPx Container

instance HasPx Scroll

instance HasPx Progress

instance HasPx Card

instance HasPx Expbody

instance HasPx Dialogbody

instance HasPx Splitview

instance HasPx Splitpane

instance HasPx Splitbody

instance HasPx Colitem

instance HasPx Appbarelement

class HasPy c where
  py :: P.Float -> Attr c msg
  py v = props [(#{const XTK_PROP_PADDING_TOP}, VF32 v), (#{const XTK_PROP_PADDING_BOTTOM}, VF32 v)]

instance HasPy Container

instance HasPy Scroll

instance HasPy Progress

instance HasPy Card

instance HasPy Expbody

instance HasPy Dialogbody

instance HasPy Splitview

instance HasPy Splitpane

instance HasPy Splitbody

instance HasPy Colitem

instance HasPy Appbarelement

class HasM c where
  m :: P.Float -> Attr c msg
  m v = props [(#{const XTK_PROP_MARGIN_LEFT}, VF32 v), (#{const XTK_PROP_MARGIN_TOP}, VF32 v), (#{const XTK_PROP_MARGIN_RIGHT}, VF32 v), (#{const XTK_PROP_MARGIN_BOTTOM}, VF32 v)]

instance HasM Container

instance HasM TextBlock

instance HasM Button

instance HasM Toggle

instance HasM Checkbox

instance HasM Radio

instance HasM Switch

instance HasM Slider

instance HasM Textbox

instance HasM Scroll

instance HasM Image

instance HasM Progress

instance HasM List

instance HasM Tab

instance HasM Card

instance HasM Divider

instance HasM Canvas

instance HasM Password

instance HasM Number

instance HasM Link

instance HasM Repeat

instance HasM Progressring

instance HasM Badge

instance HasM Tooltip

instance HasM Flyout

instance HasM Menufly

instance HasM Dropdown

instance HasM Split

instance HasM Combo

instance HasM Expander

instance HasM Exphead

instance HasM Expbody

instance HasM Infobar

instance HasM Dialog

instance HasM Dialogbody

instance HasM Menubar

instance HasM Menuitem

instance HasM Nav

instance HasM Navitem

instance HasM Tabs

instance HasM Tabitem

instance HasM Listitem

instance HasM Listbox

instance HasM Gridview

instance HasM Repeater

instance HasM Itemsview

instance HasM Flip

instance HasM Pips

instance HasM Suggest

instance HasM Togglesplit

instance HasM Radiogroup

instance HasM Rating

instance HasM Selector

instance HasM Selectoritem

instance HasM Breadcrumb

instance HasM Crumb

instance HasM Teachtip

instance HasM Tree

instance HasM Treeitem

instance HasM Refresh

instance HasM Avatar

instance HasM Pager

instance HasM Splitview

instance HasM Splitpane

instance HasM Splitbody

instance HasM Titlebar

instance HasM Scrollbar

instance HasM Looping

instance HasM Datepicker

instance HasM Timepicker

instance HasM Calendar

instance HasM Colorpicker

instance HasM Colheader

instance HasM Commandbar

instance HasM Appbarbutton

instance HasM Appbartoggle

instance HasM Appbarsep

instance HasM Appbarelement

instance HasM Groupheader

instance HasM Fonticon

instance HasM Rectangle

instance HasM Ellipse

instance HasM Line

instance HasM Polyline

instance HasM Polygon

instance HasM Path

instance HasM Segmented

instance HasM Segitem

instance HasM Settingscard

instance HasM Settingsexpander

class HasMx c where
  mx :: P.Float -> Attr c msg
  mx v = props [(#{const XTK_PROP_MARGIN_LEFT}, VF32 v), (#{const XTK_PROP_MARGIN_RIGHT}, VF32 v)]

instance HasMx Container

instance HasMx TextBlock

instance HasMx Button

instance HasMx Toggle

instance HasMx Checkbox

instance HasMx Radio

instance HasMx Switch

instance HasMx Slider

instance HasMx Textbox

instance HasMx Scroll

instance HasMx Image

instance HasMx Progress

instance HasMx List

instance HasMx Tab

instance HasMx Card

instance HasMx Divider

instance HasMx Canvas

instance HasMx Password

instance HasMx Number

instance HasMx Link

instance HasMx Repeat

instance HasMx Progressring

instance HasMx Badge

instance HasMx Tooltip

instance HasMx Flyout

instance HasMx Menufly

instance HasMx Dropdown

instance HasMx Split

instance HasMx Combo

instance HasMx Expander

instance HasMx Exphead

instance HasMx Expbody

instance HasMx Infobar

instance HasMx Dialog

instance HasMx Dialogbody

instance HasMx Menubar

instance HasMx Menuitem

instance HasMx Nav

instance HasMx Navitem

instance HasMx Tabs

instance HasMx Tabitem

instance HasMx Listitem

instance HasMx Listbox

instance HasMx Gridview

instance HasMx Repeater

instance HasMx Itemsview

instance HasMx Flip

instance HasMx Pips

instance HasMx Suggest

instance HasMx Togglesplit

instance HasMx Radiogroup

instance HasMx Rating

instance HasMx Selector

instance HasMx Selectoritem

instance HasMx Breadcrumb

instance HasMx Crumb

instance HasMx Teachtip

instance HasMx Tree

instance HasMx Treeitem

instance HasMx Refresh

instance HasMx Avatar

instance HasMx Pager

instance HasMx Splitview

instance HasMx Splitpane

instance HasMx Splitbody

instance HasMx Titlebar

instance HasMx Scrollbar

instance HasMx Looping

instance HasMx Datepicker

instance HasMx Timepicker

instance HasMx Calendar

instance HasMx Colorpicker

instance HasMx Colheader

instance HasMx Commandbar

instance HasMx Appbarbutton

instance HasMx Appbartoggle

instance HasMx Appbarsep

instance HasMx Appbarelement

instance HasMx Groupheader

instance HasMx Fonticon

instance HasMx Rectangle

instance HasMx Ellipse

instance HasMx Line

instance HasMx Polyline

instance HasMx Polygon

instance HasMx Path

instance HasMx Segmented

instance HasMx Segitem

instance HasMx Settingscard

instance HasMx Settingsexpander

class HasMy c where
  my :: P.Float -> Attr c msg
  my v = props [(#{const XTK_PROP_MARGIN_TOP}, VF32 v), (#{const XTK_PROP_MARGIN_BOTTOM}, VF32 v)]

instance HasMy Container

instance HasMy TextBlock

instance HasMy Button

instance HasMy Toggle

instance HasMy Checkbox

instance HasMy Radio

instance HasMy Switch

instance HasMy Slider

instance HasMy Textbox

instance HasMy Scroll

instance HasMy Image

instance HasMy Progress

instance HasMy List

instance HasMy Tab

instance HasMy Card

instance HasMy Divider

instance HasMy Canvas

instance HasMy Password

instance HasMy Number

instance HasMy Link

instance HasMy Repeat

instance HasMy Progressring

instance HasMy Badge

instance HasMy Tooltip

instance HasMy Flyout

instance HasMy Menufly

instance HasMy Dropdown

instance HasMy Split

instance HasMy Combo

instance HasMy Expander

instance HasMy Exphead

instance HasMy Expbody

instance HasMy Infobar

instance HasMy Dialog

instance HasMy Dialogbody

instance HasMy Menubar

instance HasMy Menuitem

instance HasMy Nav

instance HasMy Navitem

instance HasMy Tabs

instance HasMy Tabitem

instance HasMy Listitem

instance HasMy Listbox

instance HasMy Gridview

instance HasMy Repeater

instance HasMy Itemsview

instance HasMy Flip

instance HasMy Pips

instance HasMy Suggest

instance HasMy Togglesplit

instance HasMy Radiogroup

instance HasMy Rating

instance HasMy Selector

instance HasMy Selectoritem

instance HasMy Breadcrumb

instance HasMy Crumb

instance HasMy Teachtip

instance HasMy Tree

instance HasMy Treeitem

instance HasMy Refresh

instance HasMy Avatar

instance HasMy Pager

instance HasMy Splitview

instance HasMy Splitpane

instance HasMy Splitbody

instance HasMy Titlebar

instance HasMy Scrollbar

instance HasMy Looping

instance HasMy Datepicker

instance HasMy Timepicker

instance HasMy Calendar

instance HasMy Colorpicker

instance HasMy Colheader

instance HasMy Commandbar

instance HasMy Appbarbutton

instance HasMy Appbartoggle

instance HasMy Appbarsep

instance HasMy Appbarelement

instance HasMy Groupheader

instance HasMy Fonticon

instance HasMy Rectangle

instance HasMy Ellipse

instance HasMy Line

instance HasMy Polyline

instance HasMy Polygon

instance HasMy Path

instance HasMy Segmented

instance HasMy Segitem

instance HasMy Settingscard

instance HasMy Settingsexpander

class HasPadding c where
  padding :: P.Float -> P.Float -> P.Float -> P.Float -> Attr c msg
  padding l t r b = props [(#{const XTK_PROP_PADDING_LEFT}, VF32 l), (#{const XTK_PROP_PADDING_TOP}, VF32 t), (#{const XTK_PROP_PADDING_RIGHT}, VF32 r), (#{const XTK_PROP_PADDING_BOTTOM}, VF32 b)]

instance HasPadding Container

instance HasPadding Scroll

instance HasPadding Progress

instance HasPadding Card

instance HasPadding Expbody

instance HasPadding Dialogbody

instance HasPadding Splitview

instance HasPadding Splitpane

instance HasPadding Splitbody

instance HasPadding Colitem

instance HasPadding Appbarelement

class HasMargin c where
  margin :: P.Float -> P.Float -> P.Float -> P.Float -> Attr c msg
  margin l t r b = props [(#{const XTK_PROP_MARGIN_LEFT}, VF32 l), (#{const XTK_PROP_MARGIN_TOP}, VF32 t), (#{const XTK_PROP_MARGIN_RIGHT}, VF32 r), (#{const XTK_PROP_MARGIN_BOTTOM}, VF32 b)]

instance HasMargin Container

instance HasMargin TextBlock

instance HasMargin Button

instance HasMargin Toggle

instance HasMargin Checkbox

instance HasMargin Radio

instance HasMargin Switch

instance HasMargin Slider

instance HasMargin Textbox

instance HasMargin Scroll

instance HasMargin Image

instance HasMargin Progress

instance HasMargin List

instance HasMargin Tab

instance HasMargin Card

instance HasMargin Divider

instance HasMargin Canvas

instance HasMargin Password

instance HasMargin Number

instance HasMargin Link

instance HasMargin Repeat

instance HasMargin Progressring

instance HasMargin Badge

instance HasMargin Tooltip

instance HasMargin Flyout

instance HasMargin Menufly

instance HasMargin Dropdown

instance HasMargin Split

instance HasMargin Combo

instance HasMargin Expander

instance HasMargin Exphead

instance HasMargin Expbody

instance HasMargin Infobar

instance HasMargin Dialog

instance HasMargin Dialogbody

instance HasMargin Menubar

instance HasMargin Menuitem

instance HasMargin Nav

instance HasMargin Navitem

instance HasMargin Tabs

instance HasMargin Tabitem

instance HasMargin Listitem

instance HasMargin Listbox

instance HasMargin Gridview

instance HasMargin Repeater

instance HasMargin Itemsview

instance HasMargin Flip

instance HasMargin Pips

instance HasMargin Suggest

instance HasMargin Togglesplit

instance HasMargin Radiogroup

instance HasMargin Rating

instance HasMargin Selector

instance HasMargin Selectoritem

instance HasMargin Breadcrumb

instance HasMargin Crumb

instance HasMargin Teachtip

instance HasMargin Tree

instance HasMargin Treeitem

instance HasMargin Refresh

instance HasMargin Avatar

instance HasMargin Pager

instance HasMargin Splitview

instance HasMargin Splitpane

instance HasMargin Splitbody

instance HasMargin Titlebar

instance HasMargin Scrollbar

instance HasMargin Looping

instance HasMargin Datepicker

instance HasMargin Timepicker

instance HasMargin Calendar

instance HasMargin Colorpicker

instance HasMargin Colheader

instance HasMargin Commandbar

instance HasMargin Appbarbutton

instance HasMargin Appbartoggle

instance HasMargin Appbarsep

instance HasMargin Appbarelement

instance HasMargin Groupheader

instance HasMargin Fonticon

instance HasMargin Rectangle

instance HasMargin Ellipse

instance HasMargin Line

instance HasMargin Polyline

instance HasMargin Polygon

instance HasMargin Path

instance HasMargin Segmented

instance HasMargin Segitem

instance HasMargin Settingscard

instance HasMargin Settingsexpander

class HasA11y c where
  a11y :: [A11y] -> Attr c msg
  a11y v = a11yAttr v

instance HasA11y Container

instance HasA11y TextBlock

instance HasA11y Button

instance HasA11y Toggle

instance HasA11y Checkbox

instance HasA11y Radio

instance HasA11y Switch

instance HasA11y Slider

instance HasA11y Textbox

instance HasA11y Scroll

instance HasA11y Image

instance HasA11y Progress

instance HasA11y List

instance HasA11y Tab

instance HasA11y Card

instance HasA11y Divider

instance HasA11y Canvas

instance HasA11y Password

instance HasA11y Number

instance HasA11y Link

instance HasA11y Repeat

instance HasA11y Progressring

instance HasA11y Badge

instance HasA11y Tooltip

instance HasA11y Flyout

instance HasA11y Menufly

instance HasA11y Dropdown

instance HasA11y Split

instance HasA11y Combo

instance HasA11y Expander

instance HasA11y Exphead

instance HasA11y Expbody

instance HasA11y Infobar

instance HasA11y Dialog

instance HasA11y Dialogbody

instance HasA11y Menubar

instance HasA11y Menuitem

instance HasA11y Nav

instance HasA11y Navitem

instance HasA11y Tabs

instance HasA11y Tabitem

instance HasA11y Listitem

instance HasA11y Listbox

instance HasA11y Gridview

instance HasA11y Repeater

instance HasA11y Itemsview

instance HasA11y Flip

instance HasA11y Pips

instance HasA11y Suggest

instance HasA11y Togglesplit

instance HasA11y Radiogroup

instance HasA11y Rating

instance HasA11y Selector

instance HasA11y Selectoritem

instance HasA11y Breadcrumb

instance HasA11y Crumb

instance HasA11y Teachtip

instance HasA11y Tree

instance HasA11y Treeitem

instance HasA11y Refresh

instance HasA11y Avatar

instance HasA11y Pager

instance HasA11y Splitview

instance HasA11y Splitpane

instance HasA11y Splitbody

instance HasA11y Titlebar

instance HasA11y Scrollbar

instance HasA11y Looping

instance HasA11y Datepicker

instance HasA11y Timepicker

instance HasA11y Calendar

instance HasA11y Colorpicker

instance HasA11y Colheader

instance HasA11y Colitem

instance HasA11y Commandbar

instance HasA11y Appbarbutton

instance HasA11y Appbartoggle

instance HasA11y Appbarsep

instance HasA11y Appbarelement

instance HasA11y Groupheader

instance HasA11y Fonticon

instance HasA11y Rectangle

instance HasA11y Ellipse

instance HasA11y Line

instance HasA11y Polyline

instance HasA11y Polygon

instance HasA11y Path

instance HasA11y Segmented

instance HasA11y Segitem

instance HasA11y Settingscard

instance HasA11y Settingsexpander

class HasOnDraghover c where
  onDraghover :: (P.Bool -> msg) -> Attr c msg
  onDraghover f = on #{const XTK_EVENT_DRAG_HOVER} (HBool f)

instance HasOnDraghover Container

instance HasOnDraghover Card

instance HasOnDraghover Expbody

instance HasOnDraghover Dialogbody

instance HasOnDraghover Splitpane

instance HasOnDraghover Splitbody

class HasOnDropfiles c where
  onDropfiles :: (T.Text -> msg) -> Attr c msg
  onDropfiles f = on #{const XTK_EVENT_DROP_FILES} (HStr f)

instance HasOnDropfiles Container

instance HasOnDropfiles Card

instance HasOnDropfiles Expbody

instance HasOnDropfiles Dialogbody

instance HasOnDropfiles Splitpane

instance HasOnDropfiles Splitbody

class HasOnDroptext c where
  onDroptext :: (T.Text -> msg) -> Attr c msg
  onDroptext f = on #{const XTK_EVENT_DROP_TEXT} (HStr f)

instance HasOnDroptext Container

instance HasOnDroptext Card

instance HasOnDroptext Expbody

instance HasOnDroptext Dialogbody

instance HasOnDroptext Splitpane

instance HasOnDroptext Splitbody

class HasOnDragcompleted c where
  onDragcompleted :: (P.Int -> msg) -> Attr c msg
  onDragcompleted f = on #{const XTK_EVENT_DRAG_COMPLETED} (HI32 f)

instance HasOnDragcompleted Container

instance HasOnDragcompleted Card

instance HasOnDragcompleted Expbody

instance HasOnDragcompleted Dialogbody

instance HasOnDragcompleted Splitpane

instance HasOnDragcompleted Splitbody

class HasOnKeydown c where
  onKeydown :: (KeyEvent -> P.Maybe msg) -> Attr c msg
  onKeydown f = on #{const XTK_EVENT_KEY_DOWN} (HKey (\c m -> f (decodeKeyEvent c m)))

instance HasOnKeydown Container

instance HasOnKeydown TextBlock

instance HasOnKeydown Button

instance HasOnKeydown Toggle

instance HasOnKeydown Checkbox

instance HasOnKeydown Radio

instance HasOnKeydown Switch

instance HasOnKeydown Slider

instance HasOnKeydown Textbox

instance HasOnKeydown Scroll

instance HasOnKeydown Image

instance HasOnKeydown Progress

instance HasOnKeydown List

instance HasOnKeydown Tab

instance HasOnKeydown Card

instance HasOnKeydown Divider

instance HasOnKeydown Canvas

instance HasOnKeydown Password

instance HasOnKeydown Number

instance HasOnKeydown Link

instance HasOnKeydown Repeat

instance HasOnKeydown Progressring

instance HasOnKeydown Badge

instance HasOnKeydown Tooltip

instance HasOnKeydown Flyout

instance HasOnKeydown Menufly

instance HasOnKeydown Dropdown

instance HasOnKeydown Split

instance HasOnKeydown Combo

instance HasOnKeydown Expander

instance HasOnKeydown Exphead

instance HasOnKeydown Expbody

instance HasOnKeydown Infobar

instance HasOnKeydown Dialog

instance HasOnKeydown Dialogbody

instance HasOnKeydown Menubar

instance HasOnKeydown Menuitem

instance HasOnKeydown Nav

instance HasOnKeydown Navitem

instance HasOnKeydown Tabs

instance HasOnKeydown Tabitem

instance HasOnKeydown Listitem

instance HasOnKeydown Listbox

instance HasOnKeydown Gridview

instance HasOnKeydown Repeater

instance HasOnKeydown Itemsview

instance HasOnKeydown Flip

instance HasOnKeydown Pips

instance HasOnKeydown Suggest

instance HasOnKeydown Togglesplit

instance HasOnKeydown Radiogroup

instance HasOnKeydown Rating

instance HasOnKeydown Selector

instance HasOnKeydown Selectoritem

instance HasOnKeydown Breadcrumb

instance HasOnKeydown Crumb

instance HasOnKeydown Teachtip

instance HasOnKeydown Tree

instance HasOnKeydown Treeitem

instance HasOnKeydown Refresh

instance HasOnKeydown Avatar

instance HasOnKeydown Pager

instance HasOnKeydown Splitview

instance HasOnKeydown Splitpane

instance HasOnKeydown Splitbody

instance HasOnKeydown Titlebar

instance HasOnKeydown Scrollbar

instance HasOnKeydown Looping

instance HasOnKeydown Datepicker

instance HasOnKeydown Timepicker

instance HasOnKeydown Calendar

instance HasOnKeydown Colorpicker

instance HasOnKeydown Colheader

instance HasOnKeydown Colitem

instance HasOnKeydown Commandbar

instance HasOnKeydown Appbarbutton

instance HasOnKeydown Appbartoggle

instance HasOnKeydown Appbarsep

instance HasOnKeydown Appbarelement

instance HasOnKeydown Groupheader

instance HasOnKeydown Navslot

instance HasOnKeydown Frame

instance HasOnKeydown Fonticon

instance HasOnKeydown Rectangle

instance HasOnKeydown Ellipse

instance HasOnKeydown Line

instance HasOnKeydown Polyline

instance HasOnKeydown Polygon

instance HasOnKeydown Path

instance HasOnKeydown Segmented

instance HasOnKeydown Segitem

instance HasOnKeydown Settingscard

instance HasOnKeydown Settingsexpander

class HasOnKeyup c where
  onKeyup :: (KeyEvent -> P.Maybe msg) -> Attr c msg
  onKeyup f = on #{const XTK_EVENT_KEY_UP} (HKey (\c m -> f (decodeKeyEvent c m)))

instance HasOnKeyup Container

instance HasOnKeyup TextBlock

instance HasOnKeyup Button

instance HasOnKeyup Toggle

instance HasOnKeyup Checkbox

instance HasOnKeyup Radio

instance HasOnKeyup Switch

instance HasOnKeyup Slider

instance HasOnKeyup Textbox

instance HasOnKeyup Scroll

instance HasOnKeyup Image

instance HasOnKeyup Progress

instance HasOnKeyup List

instance HasOnKeyup Tab

instance HasOnKeyup Card

instance HasOnKeyup Divider

instance HasOnKeyup Canvas

instance HasOnKeyup Password

instance HasOnKeyup Number

instance HasOnKeyup Link

instance HasOnKeyup Repeat

instance HasOnKeyup Progressring

instance HasOnKeyup Badge

instance HasOnKeyup Tooltip

instance HasOnKeyup Flyout

instance HasOnKeyup Menufly

instance HasOnKeyup Dropdown

instance HasOnKeyup Split

instance HasOnKeyup Combo

instance HasOnKeyup Expander

instance HasOnKeyup Exphead

instance HasOnKeyup Expbody

instance HasOnKeyup Infobar

instance HasOnKeyup Dialog

instance HasOnKeyup Dialogbody

instance HasOnKeyup Menubar

instance HasOnKeyup Menuitem

instance HasOnKeyup Nav

instance HasOnKeyup Navitem

instance HasOnKeyup Tabs

instance HasOnKeyup Tabitem

instance HasOnKeyup Listitem

instance HasOnKeyup Listbox

instance HasOnKeyup Gridview

instance HasOnKeyup Repeater

instance HasOnKeyup Itemsview

instance HasOnKeyup Flip

instance HasOnKeyup Pips

instance HasOnKeyup Suggest

instance HasOnKeyup Togglesplit

instance HasOnKeyup Radiogroup

instance HasOnKeyup Rating

instance HasOnKeyup Selector

instance HasOnKeyup Selectoritem

instance HasOnKeyup Breadcrumb

instance HasOnKeyup Crumb

instance HasOnKeyup Teachtip

instance HasOnKeyup Tree

instance HasOnKeyup Treeitem

instance HasOnKeyup Refresh

instance HasOnKeyup Avatar

instance HasOnKeyup Pager

instance HasOnKeyup Splitview

instance HasOnKeyup Splitpane

instance HasOnKeyup Splitbody

instance HasOnKeyup Titlebar

instance HasOnKeyup Scrollbar

instance HasOnKeyup Looping

instance HasOnKeyup Datepicker

instance HasOnKeyup Timepicker

instance HasOnKeyup Calendar

instance HasOnKeyup Colorpicker

instance HasOnKeyup Colheader

instance HasOnKeyup Colitem

instance HasOnKeyup Commandbar

instance HasOnKeyup Appbarbutton

instance HasOnKeyup Appbartoggle

instance HasOnKeyup Appbarsep

instance HasOnKeyup Appbarelement

instance HasOnKeyup Groupheader

instance HasOnKeyup Navslot

instance HasOnKeyup Frame

instance HasOnKeyup Fonticon

instance HasOnKeyup Rectangle

instance HasOnKeyup Ellipse

instance HasOnKeyup Line

instance HasOnKeyup Polyline

instance HasOnKeyup Polygon

instance HasOnKeyup Path

instance HasOnKeyup Segmented

instance HasOnKeyup Segitem

instance HasOnKeyup Settingscard

instance HasOnKeyup Settingsexpander

class HasFontsize c where
  fontsize :: P.Float -> Attr c msg
  fontsize v = prop #{const XTK_PROP_FONT_SIZE} (VF32 v)

instance HasFontsize TextBlock

instance HasFontsize Fonticon

class HasFontweight c where
  fontweight :: FontWeight -> Attr c msg
  fontweight v = prop #{const XTK_PROP_FONT_WEIGHT} (VEnum (toC v))

instance HasFontweight TextBlock

instance HasFontweight Fonticon

class HasFontstyle c where
  fontstyle :: FontStyle -> Attr c msg
  fontstyle v = prop #{const XTK_PROP_FONT_STYLE} (VEnum (toC v))

instance HasFontstyle TextBlock

class HasDecorations c where
  decorations :: P.Int -> Attr c msg
  decorations v = prop #{const XTK_PROP_TEXT_DECORATIONS} (VI32 (P.fromIntegral v))

instance HasDecorations TextBlock

class HasTextalign c where
  textalign :: TextAlign -> Attr c msg
  textalign v = prop #{const XTK_PROP_TEXT_ALIGN} (VEnum (toC v))

instance HasTextalign TextBlock

instance HasTextalign Textbox

instance HasTextalign Number

instance HasTextalign Colitem

class HasFg c where
  fg :: Word32 -> Attr c msg
  fg v = prop #{const XTK_PROP_FOREGROUND} (VColor v)

instance HasFg TextBlock

instance HasFg Fonticon

class HasMaxlines c where
  maxlines :: P.Int -> Attr c msg
  maxlines v = prop #{const XTK_PROP_MAX_LINES} (VI32 (P.fromIntegral v))

instance HasMaxlines TextBlock

class HasTrim c where
  trim :: TextTrim -> Attr c msg
  trim v = prop #{const XTK_PROP_TEXT_TRIM} (VEnum (toC v))

instance HasTrim TextBlock

class HasTextwrap c where
  textwrap :: P.Bool -> Attr c msg
  textwrap v = prop #{const XTK_PROP_TEXT_WRAP} (VBool v)

instance HasTextwrap TextBlock

instance HasTextwrap Textbox

class HasSelectable c where
  selectable :: P.Bool -> Attr c msg
  selectable v = prop #{const XTK_PROP_SELECTABLE} (VBool v)

instance HasSelectable TextBlock

class HasFontfamily c where
  fontfamily :: T.Text -> Attr c msg
  fontfamily v = prop #{const XTK_PROP_FONT_FAMILY} (VStr v)

instance HasFontfamily TextBlock

instance HasFontfamily Fonticon

class HasEnabled c where
  enabled :: P.Bool -> Attr c msg
  enabled v = prop #{const XTK_PROP_ENABLED} (VBool v)

instance HasEnabled Button

instance HasEnabled Toggle

instance HasEnabled Checkbox

instance HasEnabled Radio

instance HasEnabled Switch

instance HasEnabled Slider

instance HasEnabled Textbox

instance HasEnabled List

instance HasEnabled Password

instance HasEnabled Number

instance HasEnabled Link

instance HasEnabled Repeat

instance HasEnabled Tooltip

instance HasEnabled Flyout

instance HasEnabled Menufly

instance HasEnabled Dropdown

instance HasEnabled Split

instance HasEnabled Combo

instance HasEnabled Exphead

instance HasEnabled Menuitem

instance HasEnabled Nav

instance HasEnabled Navitem

instance HasEnabled Tabs

instance HasEnabled Tabitem

instance HasEnabled Listitem

instance HasEnabled Listbox

instance HasEnabled Gridview

instance HasEnabled Repeater

instance HasEnabled Itemsview

instance HasEnabled Suggest

instance HasEnabled Togglesplit

instance HasEnabled Radiogroup

instance HasEnabled Rating

instance HasEnabled Selector

instance HasEnabled Selectoritem

instance HasEnabled Breadcrumb

instance HasEnabled Crumb

instance HasEnabled Tree

instance HasEnabled Treeitem

instance HasEnabled Titlebar

instance HasEnabled Scrollbar

instance HasEnabled Looping

instance HasEnabled Datepicker

instance HasEnabled Timepicker

instance HasEnabled Calendar

instance HasEnabled Colorpicker

instance HasEnabled Colitem

instance HasEnabled Commandbar

instance HasEnabled Appbarbutton

instance HasEnabled Appbartoggle

instance HasEnabled Appbarelement

instance HasEnabled Segmented

instance HasEnabled Segitem

instance HasEnabled Settingscard

instance HasEnabled Settingsexpander

class HasIcon c where
  icon :: T.Text -> Attr c msg
  icon v = prop #{const XTK_PROP_ICON} (VStr v)

instance HasIcon Button

instance HasIcon Toggle

instance HasIcon Checkbox

instance HasIcon Radio

instance HasIcon Switch

instance HasIcon Repeat

instance HasIcon Badge

instance HasIcon Dropdown

instance HasIcon Split

instance HasIcon Exphead

instance HasIcon Infobar

instance HasIcon Menuitem

instance HasIcon Navitem

instance HasIcon Tabitem

instance HasIcon Listitem

instance HasIcon Suggest

instance HasIcon Togglesplit

instance HasIcon Selectoritem

instance HasIcon Crumb

instance HasIcon Teachtip

instance HasIcon Treeitem

instance HasIcon Titlebar

instance HasIcon Appbarbutton

instance HasIcon Appbartoggle

instance HasIcon Segitem

instance HasIcon Settingscard

instance HasIcon Settingsexpander

class HasStyle c where
  type StyleV c
  style :: StyleV c -> Attr c msg

instance HasStyle Button where
  type StyleV Button = ButtonStyle
  style v = prop #{const XTK_PROP_BUTTON_STYLE} (VEnum (toC v))

instance HasStyle Repeat where
  type StyleV Repeat = ButtonStyle
  style v = prop #{const XTK_PROP_BUTTON_STYLE} (VEnum (toC v))

instance HasStyle Dropdown where
  type StyleV Dropdown = ButtonStyle
  style v = prop #{const XTK_PROP_BUTTON_STYLE} (VEnum (toC v))

instance HasStyle Split where
  type StyleV Split = ButtonStyle
  style v = prop #{const XTK_PROP_BUTTON_STYLE} (VEnum (toC v))

instance HasStyle Segmented where
  type StyleV Segmented = SegmentedStyle
  style v = prop #{const XTK_PROP_SEGMENTED_STYLE} (VEnum (toC v))

class HasClickmode c where
  clickmode :: ClickMode -> Attr c msg
  clickmode v = prop #{const XTK_PROP_CLICK_MODE} (VEnum (toC v))

instance HasClickmode Button

instance HasClickmode Toggle

instance HasClickmode Checkbox

instance HasClickmode Radio

instance HasClickmode Switch

instance HasClickmode Link

instance HasClickmode Repeat

instance HasClickmode Dropdown

instance HasClickmode Split

instance HasClickmode Togglesplit

instance HasClickmode Appbarbutton

instance HasClickmode Appbartoggle

class HasOnInvoke c where
  type OnInvokeV c msg
  onInvoke :: OnInvokeV c msg -> Attr c msg

instance HasOnInvoke Button where
  type OnInvokeV Button msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke List where
  type OnInvokeV List msg = (P.Int -> msg)
  onInvoke f = on #{const XTK_EVENT_INVOKE} (HI32 f)

instance HasOnInvoke Link where
  type OnInvokeV Link msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Repeat where
  type OnInvokeV Repeat msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Dropdown where
  type OnInvokeV Dropdown msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Split where
  type OnInvokeV Split msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Combo where
  type OnInvokeV Combo msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Infobar where
  type OnInvokeV Infobar msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Dialog where
  type OnInvokeV Dialog msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Menuitem where
  type OnInvokeV Menuitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Nav where
  type OnInvokeV Nav msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Navitem where
  type OnInvokeV Navitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Tabs where
  type OnInvokeV Tabs msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Tabitem where
  type OnInvokeV Tabitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Listitem where
  type OnInvokeV Listitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Listbox where
  type OnInvokeV Listbox msg = (P.Int -> msg)
  onInvoke f = on #{const XTK_EVENT_INVOKE} (HI32 f)

instance HasOnInvoke Gridview where
  type OnInvokeV Gridview msg = (P.Int -> msg)
  onInvoke f = on #{const XTK_EVENT_INVOKE} (HI32 f)

instance HasOnInvoke Itemsview where
  type OnInvokeV Itemsview msg = (P.Int -> msg)
  onInvoke f = on #{const XTK_EVENT_INVOKE} (HI32 f)

instance HasOnInvoke Flip where
  type OnInvokeV Flip msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Pips where
  type OnInvokeV Pips msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Togglesplit where
  type OnInvokeV Togglesplit msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Radiogroup where
  type OnInvokeV Radiogroup msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Selector where
  type OnInvokeV Selector msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Selectoritem where
  type OnInvokeV Selectoritem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Breadcrumb where
  type OnInvokeV Breadcrumb msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Crumb where
  type OnInvokeV Crumb msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Teachtip where
  type OnInvokeV Teachtip msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Tree where
  type OnInvokeV Tree msg = (P.Int -> msg)
  onInvoke f = on #{const XTK_EVENT_INVOKE} (HI32 f)

instance HasOnInvoke Treeitem where
  type OnInvokeV Treeitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Pager where
  type OnInvokeV Pager msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Titlebar where
  type OnInvokeV Titlebar msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Looping where
  type OnInvokeV Looping msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Colitem where
  type OnInvokeV Colitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Appbarbutton where
  type OnInvokeV Appbarbutton msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Segitem where
  type OnInvokeV Segitem msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

instance HasOnInvoke Settingscard where
  type OnInvokeV Settingscard msg = msg
  onInvoke m = on #{const XTK_EVENT_INVOKE} (HValue m)

class HasChecked c where
  checked :: P.Bool -> Attr c msg
  checked v = prop #{const XTK_PROP_CHECKED} (VBool v)

instance HasChecked Toggle

instance HasChecked Checkbox

instance HasChecked Radio

instance HasChecked Switch

instance HasChecked Exphead

instance HasChecked Menuitem

instance HasChecked Navitem

instance HasChecked Tabitem

instance HasChecked Listitem

instance HasChecked Togglesplit

instance HasChecked Selectoritem

instance HasChecked Crumb

instance HasChecked Treeitem

instance HasChecked Appbartoggle

instance HasChecked Segitem

class HasOnChange c where
  type OnChangeV c
  onChange :: (OnChangeV c -> msg) -> Attr c msg

instance HasOnChange Toggle where
  type OnChangeV Toggle = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Checkbox where
  type OnChangeV Checkbox = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Radio where
  type OnChangeV Radio = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Switch where
  type OnChangeV Switch = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Slider where
  type OnChangeV Slider = P.Float
  onChange f = on #{const XTK_EVENT_CHANGE_F32} (HF32 f)

instance HasOnChange Textbox where
  type OnChangeV Textbox = T.Text
  onChange f = on #{const XTK_EVENT_CHANGE_STRING} (HStr f)

instance HasOnChange Password where
  type OnChangeV Password = T.Text
  onChange f = on #{const XTK_EVENT_CHANGE_STRING} (HStr f)

instance HasOnChange Number where
  type OnChangeV Number = P.Double
  onChange f = on #{const XTK_EVENT_CHANGE_F64} (HF64 f)

instance HasOnChange Menuitem where
  type OnChangeV Menuitem = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Suggest where
  type OnChangeV Suggest = T.Text
  onChange f = on #{const XTK_EVENT_CHANGE_STRING} (HStr f)

instance HasOnChange Togglesplit where
  type OnChangeV Togglesplit = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

instance HasOnChange Scrollbar where
  type OnChangeV Scrollbar = P.Double
  onChange f = on #{const XTK_EVENT_CHANGE_F64} (HF64 f)

instance HasOnChange Appbartoggle where
  type OnChangeV Appbartoggle = P.Bool
  onChange f = on #{const XTK_EVENT_CHANGE_BOOL} (HBool f)

class HasIndeterminate c where
  indeterminate :: P.Bool -> Attr c msg
  indeterminate v = prop #{const XTK_PROP_INDETERMINATE} (VBool v)

instance HasIndeterminate Checkbox

instance HasIndeterminate Progress

instance HasIndeterminate Progressring

class HasThreestate c where
  threestate :: P.Bool -> Attr c msg
  threestate v = prop #{const XTK_PROP_IS_THREE_STATE} (VBool v)

instance HasThreestate Checkbox

class HasOnState c where
  onState :: (P.Int -> msg) -> Attr c msg
  onState f = on #{const XTK_EVENT_CHANGE_I32} (HI32 f)

instance HasOnState Checkbox

class HasGroupname c where
  groupname :: T.Text -> Attr c msg
  groupname v = prop #{const XTK_PROP_GROUP_NAME} (VStr v)

instance HasGroupname Radio

instance HasGroupname Exphead

instance HasGroupname Menuitem

instance HasGroupname Navitem

instance HasGroupname Tabitem

instance HasGroupname Listitem

instance HasGroupname Selectoritem

instance HasGroupname Crumb

instance HasGroupname Treeitem

instance HasGroupname Segitem

class HasText c where
  text :: T.Text -> Attr c msg
  text v = prop #{const XTK_PROP_TEXT} (VStr v)

instance HasText Switch

instance HasText Textbox

instance HasText Password

instance HasText Tooltip

instance HasText Flyout

instance HasText Menufly

instance HasText Combo

instance HasText Exphead

instance HasText Listitem

instance HasText Suggest

instance HasText Rating

instance HasText Avatar

class HasHeader c where
  header :: T.Text -> Attr c msg
  header v = prop #{const XTK_PROP_HEADER} (VStr v)

instance HasHeader Switch

instance HasHeader Slider

instance HasHeader Textbox

instance HasHeader Password

instance HasHeader Number

instance HasHeader Combo

instance HasHeader Suggest

instance HasHeader Datepicker

instance HasHeader Timepicker

class HasOncontent c where
  oncontent :: T.Text -> Attr c msg
  oncontent v = prop #{const XTK_PROP_ON_CONTENT} (VStr v)

instance HasOncontent Switch

class HasOffcontent c where
  offcontent :: T.Text -> Attr c msg
  offcontent v = prop #{const XTK_PROP_OFF_CONTENT} (VStr v)

instance HasOffcontent Switch

class HasMin c where
  type MinV c
  min :: MinV c -> Attr c msg

instance HasMin Slider where
  type MinV Slider = P.Float
  min v = prop #{const XTK_PROP_MIN_F32} (VF32 v)

instance HasMin Progress where
  type MinV Progress = P.Float
  min v = prop #{const XTK_PROP_MIN_F32} (VF32 v)

instance HasMin Number where
  type MinV Number = P.Double
  min v = prop #{const XTK_PROP_MIN_F64} (VF64 v)

instance HasMin Progressring where
  type MinV Progressring = P.Float
  min v = prop #{const XTK_PROP_MIN_F32} (VF32 v)

instance HasMin Scrollbar where
  type MinV Scrollbar = P.Double
  min v = prop #{const XTK_PROP_MIN_F64} (VF64 v)

class HasMax c where
  type MaxV c
  max :: MaxV c -> Attr c msg

instance HasMax Slider where
  type MaxV Slider = P.Float
  max v = prop #{const XTK_PROP_MAX_F32} (VF32 v)

instance HasMax Progress where
  type MaxV Progress = P.Float
  max v = prop #{const XTK_PROP_MAX_F32} (VF32 v)

instance HasMax Number where
  type MaxV Number = P.Double
  max v = prop #{const XTK_PROP_MAX_F64} (VF64 v)

instance HasMax Progressring where
  type MaxV Progressring = P.Float
  max v = prop #{const XTK_PROP_MAX_F32} (VF32 v)

instance HasMax Rating where
  type MaxV Rating = P.Double
  max v = prop #{const XTK_PROP_MAX_F64} (VF64 v)

instance HasMax Scrollbar where
  type MaxV Scrollbar = P.Double
  max v = prop #{const XTK_PROP_MAX_F64} (VF64 v)

class HasValue c where
  type ValueV c
  value :: ValueV c -> Attr c msg

instance HasValue Slider where
  type ValueV Slider = P.Float
  value v = prop #{const XTK_PROP_VALUE_F32} (VF32 v)

instance HasValue Progress where
  type ValueV Progress = P.Float
  value v = prop #{const XTK_PROP_VALUE_F32} (VF32 v)

instance HasValue Number where
  type ValueV Number = P.Double
  value v = prop #{const XTK_PROP_VALUE_F64} (VF64 v)

instance HasValue Progressring where
  type ValueV Progressring = P.Float
  value v = prop #{const XTK_PROP_VALUE_F32} (VF32 v)

instance HasValue Badge where
  type ValueV Badge = P.Int
  value v = prop #{const XTK_PROP_BADGE_VALUE} (VI32 (P.fromIntegral v))

instance HasValue Rating where
  type ValueV Rating = P.Double
  value v = prop #{const XTK_PROP_VALUE_F64} (VF64 v)

instance HasValue Scrollbar where
  type ValueV Scrollbar = P.Double
  value v = prop #{const XTK_PROP_VALUE_F64} (VF64 v)

class HasStep c where
  type StepV c
  step :: StepV c -> Attr c msg

instance HasStep Slider where
  type StepV Slider = P.Float
  step v = prop #{const XTK_PROP_STEP_F32} (VF32 v)

instance HasStep Number where
  type StepV Number = P.Double
  step v = prop #{const XTK_PROP_STEP_F64} (VF64 v)

instance HasStep Timepicker where
  type StepV Timepicker = P.Int
  step v = prop #{const XTK_PROP_MINUTE_INCREMENT} (VI32 (P.fromIntegral v))

class HasTick c where
  tick :: P.Float -> Attr c msg
  tick v = prop #{const XTK_PROP_TICK_FREQUENCY} (VF32 v)

instance HasTick Slider

class HasTickplace c where
  tickplace :: TickPlacement -> Attr c msg
  tickplace v = prop #{const XTK_PROP_TICK_PLACEMENT} (VEnum (toC v))

instance HasTickplace Slider

class HasSnapsto c where
  snapsto :: SliderSnap -> Attr c msg
  snapsto v = prop #{const XTK_PROP_SLIDER_SNAPS_TO} (VEnum (toC v))

instance HasSnapsto Slider

class HasSmallchange c where
  smallchange :: P.Float -> Attr c msg
  smallchange v = prop #{const XTK_PROP_SMALL_CHANGE} (VF32 v)

instance HasSmallchange Slider

instance HasSmallchange Scrollbar

class HasLargechange c where
  largechange :: P.Float -> Attr c msg
  largechange v = prop #{const XTK_PROP_LARGE_CHANGE} (VF32 v)

instance HasLargechange Slider

instance HasLargechange Scrollbar

class HasRange c where
  range :: P.Bool -> Attr c msg
  range v = prop #{const XTK_PROP_IS_RANGE} (VBool v)

instance HasRange Slider

class HasRangestart c where
  rangestart :: P.Float -> Attr c msg
  rangestart v = prop #{const XTK_PROP_RANGE_START} (VF32 v)

instance HasRangestart Slider

class HasRangeend c where
  rangeend :: P.Float -> Attr c msg
  rangeend v = prop #{const XTK_PROP_RANGE_END} (VF32 v)

instance HasRangeend Slider

class HasReversed c where
  reversed :: P.Bool -> Attr c msg
  reversed v = prop #{const XTK_PROP_DIRECTION_REVERSED} (VBool v)

instance HasReversed Slider

class HasThumbtip c where
  thumbtip :: P.Bool -> Attr c msg
  thumbtip v = prop #{const XTK_PROP_THUMB_TOOLTIP} (VBool v)

instance HasThumbtip Slider

class HasVtip c where
  vtip :: VerticalTipPlacement -> Attr c msg
  vtip v = prop #{const XTK_PROP_VERTICAL_TIP_PLACEMENT} (VEnum (toC v))

instance HasVtip Slider

class HasOnRange c where
  onRange :: (RangeEvent -> msg) -> Attr c msg
  onRange f = on #{const XTK_EVENT_CHANGE_RANGE} (HRange f)

instance HasOnRange Slider

class HasOnThumbstart c where
  onThumbstart :: (P.Int -> msg) -> Attr c msg
  onThumbstart f = on #{const XTK_EVENT_THUMB_DRAG_START} (HI32 f)

instance HasOnThumbstart Slider

class HasOnThumbend c where
  onThumbend :: (P.Int -> msg) -> Attr c msg
  onThumbend f = on #{const XTK_EVENT_THUMB_DRAG_END} (HI32 f)

instance HasOnThumbend Slider

class HasMultiline c where
  multiline :: P.Bool -> Attr c msg
  multiline v = prop #{const XTK_PROP_MULTILINE} (VBool v)

instance HasMultiline Textbox

class HasReadonly c where
  readonly :: P.Bool -> Attr c msg
  readonly v = prop #{const XTK_PROP_READ_ONLY} (VBool v)

instance HasReadonly Textbox

instance HasReadonly Rating

class HasDescription c where
  description :: T.Text -> Attr c msg
  description v = prop #{const XTK_PROP_DESCRIPTION} (VStr v)

instance HasDescription Textbox

instance HasDescription Password

instance HasDescription Number

instance HasDescription Combo

instance HasDescription Suggest

instance HasDescription Settingscard

instance HasDescription Settingsexpander

class HasMaxlength c where
  maxlength :: P.Int -> Attr c msg
  maxlength v = prop #{const XTK_PROP_MAX_LENGTH} (VI32 (P.fromIntegral v))

instance HasMaxlength Textbox

instance HasMaxlength Password

class HasCasing c where
  casing :: Casing -> Attr c msg
  casing v = prop #{const XTK_PROP_CHARACTER_CASING} (VEnum (toC v))

instance HasCasing Textbox

class HasSelstart c where
  selstart :: P.Int -> Attr c msg
  selstart v = prop #{const XTK_PROP_SELECTION_START} (VI32 (P.fromIntegral v))

instance HasSelstart Textbox

class HasSellength c where
  sellength :: P.Int -> Attr c msg
  sellength v = prop #{const XTK_PROP_SELECTION_LENGTH} (VI32 (P.fromIntegral v))

instance HasSellength Textbox

class HasOnSelection c where
  onSelection :: (RangeEvent -> msg) -> Attr c msg
  onSelection f = on #{const XTK_EVENT_SELECTION_CHANGED} (HRange f)

instance HasOnSelection Textbox

class HasOnPaste c where
  onPaste :: (T.Text -> msg) -> Attr c msg
  onPaste f = on #{const XTK_EVENT_PASTE} (HStr f)

instance HasOnPaste Textbox

class HasX c where
  x :: P.Float -> Attr c msg
  x v = prop #{const XTK_PROP_SCROLL_X} (VF32 v)

instance HasX Scroll

instance HasX List

instance HasX Listbox

instance HasX Gridview

instance HasX Repeater

instance HasX Itemsview

instance HasX Tree

instance HasX Colheader

class HasY c where
  y :: P.Float -> Attr c msg
  y v = prop #{const XTK_PROP_SCROLL_Y} (VF32 v)

instance HasY Scroll

instance HasY List

instance HasY Listbox

instance HasY Gridview

instance HasY Repeater

instance HasY Itemsview

instance HasY Tree

class HasHbar c where
  hbar :: ScrollBarVis -> Attr c msg
  hbar v = prop #{const XTK_PROP_H_SCROLLBAR_VIS} (VEnum (toC v))

instance HasHbar Scroll

class HasVbar c where
  vbar :: ScrollBarVis -> Attr c msg
  vbar v = prop #{const XTK_PROP_V_SCROLLBAR_VIS} (VEnum (toC v))

instance HasVbar Scroll

class HasHmode c where
  hmode :: ScrollMode -> Attr c msg
  hmode v = prop #{const XTK_PROP_H_SCROLL_MODE} (VEnum (toC v))

instance HasHmode Scroll

class HasVmode c where
  vmode :: ScrollMode -> Attr c msg
  vmode v = prop #{const XTK_PROP_V_SCROLL_MODE} (VEnum (toC v))

instance HasVmode Scroll

class HasHanchor c where
  hanchor :: P.Float -> Attr c msg
  hanchor v = prop #{const XTK_PROP_H_ANCHOR_RATIO} (VF32 v)

instance HasHanchor Scroll

class HasVanchor c where
  vanchor :: P.Float -> Attr c msg
  vanchor v = prop #{const XTK_PROP_V_ANCHOR_RATIO} (VF32 v)

instance HasVanchor Scroll

class HasOnScroll c where
  onScroll :: (ScrollPos -> msg) -> Attr c msg
  onScroll f = on #{const XTK_EVENT_SCROLL} (HScroll f)

instance HasOnScroll Scroll

instance HasOnScroll List

instance HasOnScroll Listbox

instance HasOnScroll Gridview

instance HasOnScroll Repeater

instance HasOnScroll Itemsview

instance HasOnScroll Tree

instance HasOnScroll Colheader

class HasOnScrollend c where
  onScrollend :: (ScrollPos -> msg) -> Attr c msg
  onScrollend f = on #{const XTK_EVENT_SCROLL_COMPLETED} (HScroll f)

instance HasOnScrollend Scroll

class HasSrc c where
  src :: Word64 -> Attr c msg
  src v = prop #{const XTK_PROP_IMAGE_SOURCE} (VRes v)

instance HasSrc Image

instance HasSrc Avatar

class HasFit c where
  fit :: ImageStretch -> Attr c msg
  fit v = prop #{const XTK_PROP_IMAGE_STRETCH} (VEnum (toC v))

instance HasFit Image

instance HasFit Avatar

class HasNl c where
  nl :: P.Float -> Attr c msg
  nl v = prop #{const XTK_PROP_NINE_GRID_LEFT} (VF32 v)

instance HasNl Image

class HasNt c where
  nt :: P.Float -> Attr c msg
  nt v = prop #{const XTK_PROP_NINE_GRID_TOP} (VF32 v)

instance HasNt Image

class HasNr c where
  nr :: P.Float -> Attr c msg
  nr v = prop #{const XTK_PROP_NINE_GRID_RIGHT} (VF32 v)

instance HasNr Image

class HasNb c where
  nb :: P.Float -> Attr c msg
  nb v = prop #{const XTK_PROP_NINE_GRID_BOTTOM} (VF32 v)

instance HasNb Image

class HasOnOpened c where
  type OnOpenedV c
  onOpened :: msg -> Attr c msg

instance HasOnOpened Image where
  type OnOpenedV Image = ()
  onOpened m = on #{const XTK_EVENT_IMAGE_OPENED} (HValue m)

instance HasOnOpened Tooltip where
  type OnOpenedV Tooltip = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Flyout where
  type OnOpenedV Flyout = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Menufly where
  type OnOpenedV Menufly = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Infobar where
  type OnOpenedV Infobar = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Dialog where
  type OnOpenedV Dialog = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Nav where
  type OnOpenedV Nav = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Teachtip where
  type OnOpenedV Teachtip = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Splitview where
  type OnOpenedV Splitview = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

instance HasOnOpened Commandbar where
  type OnOpenedV Commandbar = ()
  onOpened m = on #{const XTK_EVENT_OPENED} (HValue m)

class HasOnFailed c where
  onFailed :: msg -> Attr c msg
  onFailed m = on #{const XTK_EVENT_IMAGE_FAILED} (HValue m)

instance HasOnFailed Image

class HasState c where
  state :: ProgressState -> Attr c msg
  state v = prop #{const XTK_PROP_PROGRESS_STATE} (VEnum (toC v))

instance HasState Progress

instance HasState Progressring

class HasBorder_width c where
  border_width :: P.Float -> Attr c msg
  border_width v = prop #{const XTK_PROP_PROGRESS_BORDER_WIDTH} (VF32 v)

instance HasBorder_width Progress

class HasSel c where
  sel :: P.Int -> Attr c msg
  sel v = prop #{const XTK_PROP_SELECTED_INDEX} (VI32 (P.fromIntegral v))

instance HasSel List

instance HasSel Combo

instance HasSel Nav

instance HasSel Tabs

instance HasSel Listbox

instance HasSel Gridview

instance HasSel Repeater

instance HasSel Itemsview

instance HasSel Flip

instance HasSel Pips

instance HasSel Radiogroup

instance HasSel Selector

instance HasSel Breadcrumb

instance HasSel Tree

instance HasSel Pager

instance HasSel Looping

instance HasSel Segmented

class HasNitem c where
  nitem :: P.Int -> Attr c msg
  nitem v = prop #{const XTK_PROP_ITEM_COUNT} (VI32 (P.fromIntegral v))

instance HasNitem List

instance HasNitem Tabs

instance HasNitem Listbox

instance HasNitem Gridview

instance HasNitem Repeater

instance HasNitem Itemsview

instance HasNitem Pips

instance HasNitem Radiogroup

instance HasNitem Selector

instance HasNitem Breadcrumb

instance HasNitem Tree

instance HasNitem Pager

instance HasNitem Looping

instance HasNitem Segmented

class HasItemh c where
  itemh :: P.Float -> Attr c msg
  itemh v = prop #{const XTK_PROP_ITEM_HEIGHT} (VF32 v)

instance HasItemh List

instance HasItemh Listbox

instance HasItemh Gridview

instance HasItemh Repeater

instance HasItemh Itemsview

instance HasItemh Tree

instance HasItemh Looping

class HasItemw c where
  itemw :: P.Float -> Attr c msg
  itemw v = prop #{const XTK_PROP_ITEM_WIDTH} (VF32 v)

instance HasItemw List

instance HasItemw Listbox

instance HasItemw Gridview

instance HasItemw Repeater

instance HasItemw Itemsview

instance HasItemw Looping

class HasNcol c where
  ncol :: P.Int -> Attr c msg
  ncol v = prop #{const XTK_PROP_COLUMN_COUNT} (VI32 (P.fromIntegral v))

instance HasNcol List

instance HasNcol Listbox

instance HasNcol Gridview

instance HasNcol Repeater

instance HasNcol Itemsview

instance HasNcol Radiogroup

class HasMode c where
  type ModeV c
  mode :: ModeV c -> Attr c msg

instance HasMode List where
  type ModeV List = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Listbox where
  type ModeV Listbox = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Gridview where
  type ModeV Gridview = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Repeater where
  type ModeV Repeater = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Itemsview where
  type ModeV Itemsview = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Tree where
  type ModeV Tree = TreeSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Calendar where
  type ModeV Calendar = CalendarMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

instance HasMode Commandbar where
  type ModeV Commandbar = AppBarMode
  mode v = prop #{const XTK_PROP_CLOSED_DISPLAY_MODE} (VEnum (toC v))

instance HasMode Segmented where
  type ModeV Segmented = ListSelMode
  mode v = prop #{const XTK_PROP_SELECTION_MODE} (VEnum (toC v))

class HasFirst c where
  type FirstV c
  first :: FirstV c -> Attr c msg

instance HasFirst List where
  type FirstV List = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Listbox where
  type FirstV Listbox = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Gridview where
  type FirstV Gridview = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Repeater where
  type FirstV Repeater = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Itemsview where
  type FirstV Itemsview = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Tree where
  type FirstV Tree = P.Int
  first v = prop #{const XTK_PROP_REALIZED_FIRST} (VI32 (P.fromIntegral v))

instance HasFirst Pager where
  type FirstV Pager = PagerButtonVis
  first v = prop #{const XTK_PROP_FIRST_BUTTON} (VEnum (toC v))

class HasRectsel c where
  rectsel :: P.Bool -> Attr c msg
  rectsel v = prop #{const XTK_PROP_RECTANGLE_SELECTION} (VBool v)

instance HasRectsel List

instance HasRectsel Listbox

instance HasRectsel Gridview

instance HasRectsel Repeater

class HasMulticheck c where
  multicheck :: P.Bool -> Attr c msg
  multicheck v = prop #{const XTK_PROP_MULTI_CHECKBOX} (VBool v)

instance HasMulticheck List

instance HasMulticheck Listbox

instance HasMulticheck Gridview

instance HasMulticheck Repeater

instance HasMulticheck Itemsview

class HasFollowfocus c where
  followfocus :: P.Bool -> Attr c msg
  followfocus v = prop #{const XTK_PROP_SELECTION_FOLLOWS_FOCUS} (VBool v)

instance HasFollowfocus List

instance HasFollowfocus Nav

instance HasFollowfocus Listbox

instance HasFollowfocus Gridview

instance HasFollowfocus Repeater

instance HasFollowfocus Itemsview

class HasCachelen c where
  cachelen :: P.Float -> Attr c msg
  cachelen v = prop #{const XTK_PROP_CACHE_LENGTH} (VF32 v)

instance HasCachelen List

instance HasCachelen Listbox

instance HasCachelen Gridview

instance HasCachelen Repeater

instance HasCachelen Itemsview

class HasContentw c where
  contentw :: P.Float -> Attr c msg
  contentw v = prop #{const XTK_PROP_CONTENT_WIDTH} (VF32 v)

instance HasContentw List

instance HasContentw Listbox

instance HasContentw Gridview

instance HasContentw Repeater

instance HasContentw Itemsview

instance HasContentw Tree

class HasSelranges c where
  selranges :: [SelRange] -> Attr c msg
  selranges v = prop #{const XTK_PROP_SELECTED_RANGES} (VBytes (encodeSelRanges v))

instance HasSelranges List

instance HasSelranges Listbox

instance HasSelranges Gridview

instance HasSelranges Itemsview

instance HasSelranges Segmented

class HasNames c where
  names :: [T.Text] -> Attr c msg
  names v = model (MStrings v)

instance HasNames List

instance HasNames Listbox

instance HasNames Gridview

class HasOnSelect c where
  type OnSelectV c
  onSelect :: (OnSelectV c -> msg) -> Attr c msg

instance HasOnSelect List where
  type OnSelectV List = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Combo where
  type OnSelectV Combo = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Nav where
  type OnSelectV Nav = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Tabs where
  type OnSelectV Tabs = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Listbox where
  type OnSelectV Listbox = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Gridview where
  type OnSelectV Gridview = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Itemsview where
  type OnSelectV Itemsview = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Flip where
  type OnSelectV Flip = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Pips where
  type OnSelectV Pips = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Suggest where
  type OnSelectV Suggest = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Radiogroup where
  type OnSelectV Radiogroup = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Selector where
  type OnSelectV Selector = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Tree where
  type OnSelectV Tree = IndexBoolEvent
  onSelect f = on #{const XTK_EVENT_TREE_SELECT} (HIndexBool f)

instance HasOnSelect Treeitem where
  type OnSelectV Treeitem = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Pager where
  type OnSelectV Pager = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Looping where
  type OnSelectV Looping = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnSelect Segmented where
  type OnSelectV Segmented = P.Int
  onSelect f = on #{const XTK_EVENT_SELECT} (HI32 f)

class HasOnSelectranges c where
  onSelectranges :: (RangesEvent -> msg) -> Attr c msg
  onSelectranges f = on #{const XTK_EVENT_SELECT_RANGES} (HRanges f)

instance HasOnSelectranges List

instance HasOnSelectranges Listbox

instance HasOnSelectranges Gridview

instance HasOnSelectranges Itemsview

instance HasOnSelectranges Segmented

class HasDl c where
  dl :: B.ByteString -> Attr c msg
  dl v = prop #{const XTK_PROP_CANVAS_DL} (VBytes v)

instance HasDl Canvas

class HasPasswordchar c where
  passwordchar :: T.Text -> Attr c msg
  passwordchar v = prop #{const XTK_PROP_PASSWORD_CHAR} (VStr v)

instance HasPasswordchar Password

class HasReveal c where
  reveal :: RevealMode -> Attr c msg
  reveal v = prop #{const XTK_PROP_REVEAL_MODE} (VEnum (toC v))

instance HasReveal Password

class HasSpin c where
  spin :: SpinPlacement -> Attr c msg
  spin v = prop #{const XTK_PROP_SPIN_PLACEMENT} (VEnum (toC v))

instance HasSpin Number

class HasLargestep c where
  largestep :: P.Double -> Attr c msg
  largestep v = prop #{const XTK_PROP_LARGE_STEP_F64} (VF64 v)

instance HasLargestep Number

class HasValidation c where
  validation :: NumberValidation -> Attr c msg
  validation v = prop #{const XTK_PROP_VALIDATION_MODE} (VEnum (toC v))

instance HasValidation Number

class HasWrapenabled c where
  wrapenabled :: P.Bool -> Attr c msg
  wrapenabled v = prop #{const XTK_PROP_WRAP_ENABLED} (VBool v)

instance HasWrapenabled Number

class HasExpression c where
  expression :: P.Bool -> Attr c msg
  expression v = prop #{const XTK_PROP_ACCEPTS_EXPRESSION} (VBool v)

instance HasExpression Number

class HasPlaceholder c where
  type PlaceholderV c
  placeholder :: PlaceholderV c -> Attr c msg

instance HasPlaceholder Number where
  type PlaceholderV Number = T.Text
  placeholder v = prop #{const XTK_PROP_PLACEHOLDER} (VStr v)

instance HasPlaceholder Rating where
  type PlaceholderV Rating = P.Double
  placeholder v = prop #{const XTK_PROP_PLACEHOLDER_F64} (VF64 v)

class HasUrl c where
  url :: T.Text -> Attr c msg
  url v = prop #{const XTK_PROP_URL} (VStr v)

instance HasUrl Link

class HasDelay c where
  delay :: P.Int -> Attr c msg
  delay v = prop #{const XTK_PROP_REPEAT_DELAY} (VI32 (P.fromIntegral v))

instance HasDelay Repeat

class HasInterval c where
  interval :: P.Int -> Attr c msg
  interval v = prop #{const XTK_PROP_REPEAT_INTERVAL} (VI32 (P.fromIntegral v))

instance HasInterval Repeat

class HasActive c where
  active :: P.Bool -> Attr c msg
  active v = prop #{const XTK_PROP_PROGRESS_ACTIVE} (VBool v)

instance HasActive Progressring

class HasBadgemode c where
  badgemode :: BadgeMode -> Attr c msg
  badgemode v = prop #{const XTK_PROP_BADGE_MODE} (VEnum (toC v))

instance HasBadgemode Badge

class HasOpen c where
  open :: P.Bool -> Attr c msg
  open v = prop #{const XTK_PROP_OPEN} (VBool v)

instance HasOpen Tooltip

instance HasOpen Flyout

instance HasOpen Menufly

instance HasOpen Combo

instance HasOpen Infobar

instance HasOpen Dialog

instance HasOpen Suggest

instance HasOpen Teachtip

instance HasOpen Splitview

instance HasOpen Commandbar

class HasPlacement c where
  type PlacementV c
  placement :: PlacementV c -> Attr c msg

instance HasPlacement Tooltip where
  type PlacementV Tooltip = FlyoutPlacement
  placement v = prop #{const XTK_PROP_PLACEMENT} (VEnum (toC v))

instance HasPlacement Flyout where
  type PlacementV Flyout = FlyoutPlacement
  placement v = prop #{const XTK_PROP_PLACEMENT} (VEnum (toC v))

instance HasPlacement Menufly where
  type PlacementV Menufly = FlyoutPlacement
  placement v = prop #{const XTK_PROP_PLACEMENT} (VEnum (toC v))

instance HasPlacement Teachtip where
  type PlacementV Teachtip = TeachingTipPlacement
  placement v = prop #{const XTK_PROP_PLACEMENT} (VEnum (toC v))

instance HasPlacement Splitview where
  type PlacementV Splitview = SplitViewPanePlacement
  placement v = prop #{const XTK_PROP_PANE_PLACEMENT} (VEnum (toC v))

class HasShowmode c where
  showmode :: FlyoutShowMode -> Attr c msg
  showmode v = prop #{const XTK_PROP_SHOW_MODE} (VEnum (toC v))

instance HasShowmode Tooltip

instance HasShowmode Flyout

instance HasShowmode Menufly

class HasOverlaymode c where
  overlaymode :: LightDismissOverlay -> Attr c msg
  overlaymode v = prop #{const XTK_PROP_OVERLAY_MODE} (VEnum (toC v))

instance HasOverlaymode Tooltip

instance HasOverlaymode Flyout

instance HasOverlaymode Menufly

instance HasOverlaymode Splitview

class HasOpenanim c where
  openanim :: P.Bool -> Attr c msg
  openanim v = prop #{const XTK_PROP_OPEN_CLOSE_ANIM} (VBool v)

instance HasOpenanim Tooltip

instance HasOpenanim Flyout

instance HasOpenanim Menufly

class HasOffsetx c where
  offsetx :: P.Float -> Attr c msg
  offsetx v = prop #{const XTK_PROP_OFFSET_X} (VF32 v)

instance HasOffsetx Tooltip

instance HasOffsetx Flyout

instance HasOffsetx Menufly

class HasOffsety c where
  offsety :: P.Float -> Attr c msg
  offsety v = prop #{const XTK_PROP_OFFSET_Y} (VF32 v)

instance HasOffsety Tooltip

instance HasOffsety Flyout

instance HasOffsety Menufly

class HasTargetid c where
  targetid :: T.Text -> Attr c msg
  targetid v = prop #{const XTK_PROP_TARGET_ID} (VStr v)

instance HasTargetid Tooltip

instance HasTargetid Flyout

instance HasTargetid Menufly

class HasOnClosed c where
  onClosed :: msg -> Attr c msg
  onClosed m = on #{const XTK_EVENT_CLOSED} (HValue m)

instance HasOnClosed Tooltip

instance HasOnClosed Flyout

instance HasOnClosed Menufly

instance HasOnClosed Infobar

instance HasOnClosed Nav

instance HasOnClosed Splitview

instance HasOnClosed Commandbar

class HasOnOpening c where
  onOpening :: msg -> Attr c msg
  onOpening m = on #{const XTK_EVENT_OPENING} (HValue m)

instance HasOnOpening Flyout

instance HasOnOpening Menufly

instance HasOnOpening Nav

instance HasOnOpening Splitview

instance HasOnOpening Commandbar

class HasOnClosing c where
  onClosing :: msg -> Attr c msg
  onClosing m = on #{const XTK_EVENT_CLOSING} (HValue m)

instance HasOnClosing Flyout

instance HasOnClosing Menufly

instance HasOnClosing Infobar

instance HasOnClosing Dialog

instance HasOnClosing Nav

instance HasOnClosing Teachtip

instance HasOnClosing Splitview

instance HasOnClosing Commandbar

class HasEditable c where
  editable :: P.Bool -> Attr c msg
  editable v = prop #{const XTK_PROP_IS_EDITABLE} (VBool v)

instance HasEditable Combo

class HasMaxdropdownh c where
  maxdropdownh :: P.Float -> Attr c msg
  maxdropdownh v = prop #{const XTK_PROP_MAX_DROPDOWN_HEIGHT} (VF32 v)

instance HasMaxdropdownh Combo

class HasTextsearch c where
  textsearch :: P.Bool -> Attr c msg
  textsearch v = prop #{const XTK_PROP_TEXT_SEARCH} (VBool v)

instance HasTextsearch Combo

class HasOnSubmit c where
  onSubmit :: (T.Text -> msg) -> Attr c msg
  onSubmit f = on #{const XTK_EVENT_SUBMIT_STRING} (HStr f)

instance HasOnSubmit Combo

class HasOnOpen c where
  onOpen :: (P.Bool -> msg) -> Attr c msg
  onOpen f = on #{const XTK_EVENT_OPEN} (HBool f)

instance HasOnOpen Combo

instance HasOnOpen Suggest

instance HasOnOpen Splitview

instance HasOnOpen Commandbar

class HasExpanded c where
  expanded :: P.Bool -> Attr c msg
  expanded v = prop #{const XTK_PROP_EXPANDED} (VBool v)

instance HasExpanded Expander

instance HasExpanded Exphead

instance HasExpanded Menuitem

instance HasExpanded Navitem

instance HasExpanded Tabitem

instance HasExpanded Listitem

instance HasExpanded Selectoritem

instance HasExpanded Crumb

instance HasExpanded Treeitem

instance HasExpanded Segitem

instance HasExpanded Settingsexpander

class HasContenth c where
  contenth :: P.Float -> Attr c msg
  contenth v = prop #{const XTK_PROP_CONTENT_HEIGHT} (VF32 v)

instance HasContenth Expander

instance HasContenth Dialog

class HasDirection c where
  type DirectionV c
  direction :: DirectionV c -> Attr c msg

instance HasDirection Expander where
  type DirectionV Expander = ExpandDirection
  direction v = prop #{const XTK_PROP_EXPAND_DIRECTION} (VEnum (toC v))

instance HasDirection Refresh where
  type DirectionV Refresh = PullDirection
  direction v = prop #{const XTK_PROP_PULL_DIRECTION} (VEnum (toC v))

class HasOnToggle c where
  onToggle :: (P.Bool -> msg) -> Attr c msg
  onToggle f = on #{const XTK_EVENT_TOGGLE} (HBool f)

instance HasOnToggle Expander

instance HasOnToggle Titlebar

instance HasOnToggle Settingsexpander

class HasOnExpanding c where
  onExpanding :: msg -> Attr c msg
  onExpanding m = on #{const XTK_EVENT_EXPANDING} (HValue m)

instance HasOnExpanding Expander

instance HasOnExpanding Settingsexpander

class HasOnCollapsed c where
  onCollapsed :: msg -> Attr c msg
  onCollapsed m = on #{const XTK_EVENT_COLLAPSED} (HValue m)

instance HasOnCollapsed Expander

instance HasOnCollapsed Settingsexpander

class HasSelected c where
  selected :: P.Bool -> Attr c msg
  selected v = prop #{const XTK_PROP_SELECTED} (VBool v)

instance HasSelected Exphead

instance HasSelected Menuitem

instance HasSelected Navitem

instance HasSelected Tabitem

instance HasSelected Listitem

instance HasSelected Selectoritem

instance HasSelected Crumb

instance HasSelected Treeitem

instance HasSelected Segitem

class HasMenukind c where
  menukind :: MenuItemKind -> Attr c msg
  menukind v = prop #{const XTK_PROP_MENU_ITEM_KIND} (VEnum (toC v))

instance HasMenukind Exphead

instance HasMenukind Menuitem

instance HasMenukind Navitem

instance HasMenukind Tabitem

instance HasMenukind Listitem

instance HasMenukind Selectoritem

instance HasMenukind Crumb

instance HasMenukind Treeitem

instance HasMenukind Segitem

class HasAccel c where
  accel :: T.Text -> Attr c msg
  accel v = prop #{const XTK_PROP_ACCELERATOR_TEXT} (VStr v)

instance HasAccel Exphead

instance HasAccel Menuitem

instance HasAccel Navitem

instance HasAccel Tabitem

instance HasAccel Listitem

instance HasAccel Selectoritem

instance HasAccel Crumb

instance HasAccel Treeitem

instance HasAccel Appbarbutton

instance HasAccel Appbartoggle

instance HasAccel Segitem

class HasMessage c where
  message :: T.Text -> Attr c msg
  message v = prop #{const XTK_PROP_MESSAGE} (VStr v)

instance HasMessage Infobar

class HasSeverity c where
  severity :: InfoBarSeverity -> Attr c msg
  severity v = prop #{const XTK_PROP_SEVERITY} (VEnum (toC v))

instance HasSeverity Infobar

class HasClosable c where
  closable :: P.Bool -> Attr c msg
  closable v = prop #{const XTK_PROP_CLOSABLE} (VBool v)

instance HasClosable Infobar

instance HasClosable Dialog

class HasIconvisible c where
  iconvisible :: P.Bool -> Attr c msg
  iconvisible v = prop #{const XTK_PROP_ICON_VISIBLE} (VBool v)

instance HasIconvisible Infobar

class HasAction c where
  action :: T.Text -> Attr c msg
  action v = prop #{const XTK_PROP_ACTION_TEXT} (VStr v)

instance HasAction Infobar

instance HasAction Teachtip

class HasOnClose c where
  onClose :: (P.Int -> msg) -> Attr c msg
  onClose f = on #{const XTK_EVENT_CLOSE} (HI32 f)

instance HasOnClose Infobar

instance HasOnClose Dialog

instance HasOnClose Tabs

instance HasOnClose Teachtip

class HasPrimary c where
  primary :: T.Text -> Attr c msg
  primary v = prop #{const XTK_PROP_PRIMARY_TEXT} (VStr v)

instance HasPrimary Dialog

class HasSecondary c where
  type SecondaryV c
  secondary :: SecondaryV c -> Attr c msg

instance HasSecondary Dialog where
  type SecondaryV Dialog = T.Text
  secondary v = prop #{const XTK_PROP_SECONDARY_TEXT} (VStr v)

instance HasSecondary Appbarbutton where
  type SecondaryV Appbarbutton = P.Bool
  secondary v = prop #{const XTK_PROP_SECONDARY} (VBool v)

instance HasSecondary Appbartoggle where
  type SecondaryV Appbartoggle = P.Bool
  secondary v = prop #{const XTK_PROP_SECONDARY} (VBool v)

instance HasSecondary Appbarsep where
  type SecondaryV Appbarsep = P.Bool
  secondary v = prop #{const XTK_PROP_SECONDARY} (VBool v)

instance HasSecondary Appbarelement where
  type SecondaryV Appbarelement = P.Bool
  secondary v = prop #{const XTK_PROP_SECONDARY} (VBool v)

class HasClose c where
  close :: T.Text -> Attr c msg
  close v = prop #{const XTK_PROP_CLOSE_TEXT} (VStr v)

instance HasClose Dialog

instance HasClose Teachtip

class HasDefault_button c where
  default_button :: DialogButton -> Attr c msg
  default_button v = prop #{const XTK_PROP_DIALOG_DEFAULT_BUTTON} (VEnum (toC v))

instance HasDefault_button Dialog

class HasPrimary_enabled c where
  primary_enabled :: P.Bool -> Attr c msg
  primary_enabled v = prop #{const XTK_PROP_PRIMARY_ENABLED} (VBool v)

instance HasPrimary_enabled Dialog

class HasSecondary_enabled c where
  secondary_enabled :: P.Bool -> Attr c msg
  secondary_enabled v = prop #{const XTK_PROP_SECONDARY_ENABLED} (VBool v)

instance HasSecondary_enabled Dialog

class HasFull_size c where
  full_size :: P.Bool -> Attr c msg
  full_size v = prop #{const XTK_PROP_FULL_SIZE} (VBool v)

instance HasFull_size Dialog

class HasDefer_close c where
  defer_close :: P.Bool -> Attr c msg
  defer_close v = prop #{const XTK_PROP_DEFER_CLOSE} (VBool v)

instance HasDefer_close Dialog

class HasDisplay c where
  type DisplayV c
  display :: DisplayV c -> Attr c msg

instance HasDisplay Nav where
  type DisplayV Nav = NavPaneMode
  display v = prop #{const XTK_PROP_DISPLAY_MODE} (VEnum (toC v))

instance HasDisplay Pager where
  type DisplayV Pager = PagerDisplayMode
  display v = prop #{const XTK_PROP_DISPLAY_MODE} (VEnum (toC v))

instance HasDisplay Splitview where
  type DisplayV Splitview = SplitViewDisplayMode
  display v = prop #{const XTK_PROP_DISPLAY_MODE} (VEnum (toC v))

instance HasDisplay Calendar where
  type DisplayV Calendar = CalendarDisplayMode
  display v = prop #{const XTK_PROP_DISPLAY_MODE} (VEnum (toC v))

class HasSettings_visible c where
  settings_visible :: P.Bool -> Attr c msg
  settings_visible v = prop #{const XTK_PROP_SETTINGS_VISIBLE} (VBool v)

instance HasSettings_visible Nav

class HasPane_title c where
  pane_title :: T.Text -> Attr c msg
  pane_title v = prop #{const XTK_PROP_PANE_TITLE} (VStr v)

instance HasPane_title Nav

class HasAlways_show_header c where
  always_show_header :: P.Bool -> Attr c msg
  always_show_header v = prop #{const XTK_PROP_ALWAYS_SHOW_HEADER} (VBool v)

instance HasAlways_show_header Nav

class HasBack_button c where
  back_button :: NavBackButton -> Attr c msg
  back_button v = prop #{const XTK_PROP_NAV_BACK_BUTTON} (VEnum (toC v))

instance HasBack_button Nav

class HasBack_enabled c where
  back_enabled :: P.Bool -> Attr c msg
  back_enabled v = prop #{const XTK_PROP_NAV_BACK_ENABLED} (VBool v)

instance HasBack_enabled Nav

class HasShowtoggle c where
  showtoggle :: P.Bool -> Attr c msg
  showtoggle v = prop #{const XTK_PROP_SHOW_PANE_TOGGLE} (VBool v)

instance HasShowtoggle Nav

instance HasShowtoggle Titlebar

class HasOpenlen c where
  openlen :: P.Float -> Attr c msg
  openlen v = prop #{const XTK_PROP_OPEN_PANE_LENGTH} (VF32 v)

instance HasOpenlen Nav

instance HasOpenlen Splitview

class HasCompactlen c where
  compactlen :: P.Float -> Attr c msg
  compactlen v = prop #{const XTK_PROP_COMPACT_PANE_LENGTH} (VF32 v)

instance HasCompactlen Nav

instance HasCompactlen Splitview

class HasCompactthresh c where
  compactthresh :: P.Float -> Attr c msg
  compactthresh v = prop #{const XTK_PROP_COMPACT_THRESHOLD} (VF32 v)

instance HasCompactthresh Nav

class HasExpandedthresh c where
  expandedthresh :: P.Float -> Attr c msg
  expandedthresh v = prop #{const XTK_PROP_EXPANDED_THRESHOLD} (VF32 v)

instance HasExpandedthresh Nav

class HasWindowTitlebar c where
  windowTitlebar :: NavTitleBar -> Attr c msg
  windowTitlebar v = navTitlebar (P.fromEnum v)

instance HasWindowTitlebar Nav

class HasAppTitle c where
  appTitle :: T.Text -> Attr c msg
  appTitle v = navTitle v

instance HasAppTitle Nav

class HasOnBackrequested c where
  onBackrequested :: msg -> Attr c msg
  onBackrequested m = on #{const XTK_EVENT_BACK_REQUESTED} (HValue m)

instance HasOnBackrequested Nav

class HasOnExpand c where
  onExpand :: (IndexBoolEvent -> msg) -> Attr c msg
  onExpand f = on #{const XTK_EVENT_TREE_EXPAND} (HIndexBool f)

instance HasOnExpand Nav

instance HasOnExpand Tree

class HasOnDisplaychanged c where
  onDisplaychanged :: (P.Int -> msg) -> Attr c msg
  onDisplaychanged f = on #{const XTK_EVENT_DISPLAY_CHANGED} (HI32 f)

instance HasOnDisplaychanged Nav

instance HasOnDisplaychanged Calendar

class HasAddvisible c where
  addvisible :: P.Bool -> Attr c msg
  addvisible v = prop #{const XTK_PROP_ADD_VISIBLE} (VBool v)

instance HasAddvisible Tabs

class HasWidthmode c where
  widthmode :: TabWidthMode -> Attr c msg
  widthmode v = prop #{const XTK_PROP_TAB_WIDTH_MODE} (VEnum (toC v))

instance HasWidthmode Tabs

class HasCloseoverlay c where
  closeoverlay :: TabCloseOverlay -> Attr c msg
  closeoverlay v = prop #{const XTK_PROP_CLOSE_OVERLAY_MODE} (VEnum (toC v))

instance HasCloseoverlay Tabs

class HasReorder c where
  reorder :: P.Bool -> Attr c msg
  reorder v = prop #{const XTK_PROP_CAN_REORDER} (VBool v)

instance HasReorder Tabs

class HasOnMove c where
  onMove :: (MoveEvent -> msg) -> Attr c msg
  onMove f = on #{const XTK_EVENT_MOVE} (HMove f)

instance HasOnMove Tabs

class HasInvoked c where
  invoked :: P.Bool -> Attr c msg
  invoked v = prop #{const XTK_PROP_ITEM_INVOKED_ENABLED} (VBool v)

instance HasInvoked Itemsview

class HasMaxvisible c where
  maxvisible :: P.Int -> Attr c msg
  maxvisible v = prop #{const XTK_PROP_MAX_VISIBLE} (VI32 (P.fromIntegral v))

instance HasMaxvisible Pips

class HasNav c where
  nav :: PipsNavVis -> Attr c msg
  nav v = prop #{const XTK_PROP_NAV_VISIBILITY} (VEnum (toC v))

instance HasNav Pips

class HasPrevvis c where
  prevvis :: PipsNavVis -> Attr c msg
  prevvis v = prop #{const XTK_PROP_PREV_VISIBILITY} (VEnum (toC v))

instance HasPrevvis Pips

class HasNextvis c where
  nextvis :: PipsNavVis -> Attr c msg
  nextvis v = prop #{const XTK_PROP_NEXT_VISIBILITY} (VEnum (toC v))

instance HasNextvis Pips

class HasMaxlist c where
  maxlist :: P.Float -> Attr c msg
  maxlist v = prop #{const XTK_PROP_MAX_SUGGESTION_HEIGHT} (VF32 v)

instance HasMaxlist Suggest

class HasUpdatetext c where
  updatetext :: P.Bool -> Attr c msg
  updatetext v = prop #{const XTK_PROP_UPDATE_TEXT_ON_SELECT} (VBool v)

instance HasUpdatetext Suggest

class HasOnQuery c where
  onQuery :: (QueryEvent -> msg) -> Attr c msg
  onQuery f = on #{const XTK_EVENT_QUERY} (HQuery f)

instance HasOnQuery Suggest

class HasInitial c where
  initial :: P.Int -> Attr c msg
  initial v = prop #{const XTK_PROP_INITIAL_VALUE} (VI32 (P.fromIntegral v))

instance HasInitial Rating

class HasClear c where
  clear :: P.Bool -> Attr c msg
  clear v = prop #{const XTK_PROP_CLEAR_ENABLED} (VBool v)

instance HasClear Rating

class HasGlyph c where
  glyph :: T.Text -> Attr c msg
  glyph v = prop #{const XTK_PROP_RATING_GLYPH} (VStr v)

instance HasGlyph Rating

class HasUnsetglyph c where
  unsetglyph :: T.Text -> Attr c msg
  unsetglyph v = prop #{const XTK_PROP_RATING_UNSET_GLYPH} (VStr v)

instance HasUnsetglyph Rating

class HasImage c where
  image :: Word64 -> Attr c msg
  image v = prop #{const XTK_PROP_RATING_IMAGE} (VRes v)

instance HasImage Rating

class HasUnsetimage c where
  unsetimage :: Word64 -> Attr c msg
  unsetimage v = prop #{const XTK_PROP_RATING_UNSET_IMAGE} (VRes v)

instance HasUnsetimage Rating

class HasPlaceholderglyph c where
  placeholderglyph :: T.Text -> Attr c msg
  placeholderglyph v = prop #{const XTK_PROP_RATING_PLACEHOLDER_GLYPH} (VStr v)

instance HasPlaceholderglyph Rating

class HasPlaceholderimage c where
  placeholderimage :: Word64 -> Attr c msg
  placeholderimage v = prop #{const XTK_PROP_RATING_PLACEHOLDER_IMAGE} (VRes v)

instance HasPlaceholderimage Rating

class HasHoverglyph c where
  hoverglyph :: T.Text -> Attr c msg
  hoverglyph v = prop #{const XTK_PROP_RATING_HOVER_GLYPH} (VStr v)

instance HasHoverglyph Rating

class HasHoverimage c where
  hoverimage :: Word64 -> Attr c msg
  hoverimage v = prop #{const XTK_PROP_RATING_HOVER_IMAGE} (VRes v)

instance HasHoverimage Rating

class HasHoverplaceholderglyph c where
  hoverplaceholderglyph :: T.Text -> Attr c msg
  hoverplaceholderglyph v = prop #{const XTK_PROP_RATING_HOVER_PLACEHOLDER_GLYPH} (VStr v)

instance HasHoverplaceholderglyph Rating

class HasHoverplaceholderimage c where
  hoverplaceholderimage :: Word64 -> Attr c msg
  hoverplaceholderimage v = prop #{const XTK_PROP_RATING_HOVER_PLACEHOLDER_IMAGE} (VRes v)

instance HasHoverplaceholderimage Rating

class HasDisabledglyph c where
  disabledglyph :: T.Text -> Attr c msg
  disabledglyph v = prop #{const XTK_PROP_RATING_DISABLED_GLYPH} (VStr v)

instance HasDisabledglyph Rating

class HasDisabledimage c where
  disabledimage :: Word64 -> Attr c msg
  disabledimage v = prop #{const XTK_PROP_RATING_DISABLED_IMAGE} (VRes v)

instance HasDisabledimage Rating

class HasOnRating c where
  onRating :: (RatingEvent -> msg) -> Attr c msg
  onRating f = on #{const XTK_EVENT_RATING_CHANGED} (HRating f)

instance HasOnRating Rating

class HasOnClick c where
  onClick :: (P.Int -> msg) -> Attr c msg
  onClick f = on #{const XTK_EVENT_SELECT} (HI32 f)

instance HasOnClick Breadcrumb

class HasSubtitle c where
  subtitle :: T.Text -> Attr c msg
  subtitle v = prop #{const XTK_PROP_SUBTITLE} (VStr v)

instance HasSubtitle Teachtip

instance HasSubtitle Titlebar

class HasActionaccent c where
  actionaccent :: P.Bool -> Attr c msg
  actionaccent v = prop #{const XTK_PROP_ACTION_ACCENT} (VBool v)

instance HasActionaccent Teachtip

class HasUntargeted c where
  untargeted :: P.Bool -> Attr c msg
  untargeted v = prop #{const XTK_PROP_UNTARGETED} (VBool v)

instance HasUntargeted Teachtip

class HasLightdismiss c where
  lightdismiss :: P.Bool -> Attr c msg
  lightdismiss v = prop #{const XTK_PROP_LIGHT_DISMISS} (VBool v)

instance HasLightdismiss Teachtip

class HasTail c where
  tail :: TeachingTipTail -> Attr c msg
  tail v = prop #{const XTK_PROP_TAIL_VISIBILITY} (VEnum (toC v))

instance HasTail Teachtip

class HasPlacementmargin c where
  placementmargin :: P.Float -> Attr c msg
  placementmargin v = prop #{const XTK_PROP_PLACEMENT_MARGIN} (VF32 v)

instance HasPlacementmargin Teachtip

class HasConstrain c where
  constrain :: P.Bool -> Attr c msg
  constrain v = prop #{const XTK_PROP_CONSTRAIN_TO_ROOT} (VBool v)

instance HasConstrain Teachtip

class HasHeroplacement c where
  heroplacement :: TeachTipHeroPlacement -> Attr c msg
  heroplacement v = prop #{const XTK_PROP_HERO_PLACEMENT} (VEnum (toC v))

instance HasHeroplacement Teachtip

class HasExpandedglyph c where
  expandedglyph :: T.Text -> Attr c msg
  expandedglyph v = prop #{const XTK_PROP_EXPANDED_GLYPH} (VStr v)

instance HasExpandedglyph Tree

class HasCollapsedglyph c where
  collapsedglyph :: T.Text -> Attr c msg
  collapsedglyph v = prop #{const XTK_PROP_COLLAPSED_GLYPH} (VStr v)

instance HasCollapsedglyph Tree

class HasCells c where
  cells :: P.Int -> Attr c msg
  cells v = prop #{const XTK_PROP_COLUMN_COUNT} (VI32 (P.fromIntegral v))

instance HasCells Tree

class HasVisualizer c where
  visualizer :: P.Float -> Attr c msg
  visualizer v = prop #{const XTK_PROP_VISUALIZER_SIZE} (VF32 v)

instance HasVisualizer Refresh

class HasThreshold c where
  threshold :: P.Float -> Attr c msg
  threshold v = prop #{const XTK_PROP_THRESHOLD_RATIO} (VF32 v)

instance HasThreshold Refresh

class HasRefreshing c where
  refreshing :: P.Bool -> Attr c msg
  refreshing v = prop #{const XTK_PROP_REFRESHING} (VBool v)

instance HasRefreshing Refresh

class HasOnRefresh c where
  onRefresh :: (P.Int -> msg) -> Attr c msg
  onRefresh f = on #{const XTK_EVENT_REFRESH} (HI32 f)

instance HasOnRefresh Refresh

class HasInitials c where
  initials :: T.Text -> Attr c msg
  initials v = prop #{const XTK_PROP_INITIALS} (VStr v)

instance HasInitials Avatar

class HasBadgeglyph c where
  badgeglyph :: T.Text -> Attr c msg
  badgeglyph v = prop #{const XTK_PROP_BADGE_GLYPH} (VStr v)

instance HasBadgeglyph Avatar

class HasBadgevalue c where
  badgevalue :: P.Int -> Attr c msg
  badgevalue v = prop #{const XTK_PROP_BADGE_VALUE} (VI32 (P.fromIntegral v))

instance HasBadgevalue Avatar

class HasBadgeimage c where
  badgeimage :: Word64 -> Attr c msg
  badgeimage v = prop #{const XTK_PROP_BADGE_IMAGE_SOURCE} (VRes v)

instance HasBadgeimage Avatar

class HasBadgetext c where
  badgetext :: T.Text -> Attr c msg
  badgetext v = prop #{const XTK_PROP_BADGE_TEXT} (VStr v)

instance HasBadgetext Avatar

class HasGroup c where
  group :: P.Bool -> Attr c msg
  group v = prop #{const XTK_PROP_IS_GROUP} (VBool v)

instance HasGroup Avatar

class HasPrev c where
  prev :: PagerButtonVis -> Attr c msg
  prev v = prop #{const XTK_PROP_PREVIOUS_BUTTON} (VEnum (toC v))

instance HasPrev Pager

class HasNext c where
  next :: PagerButtonVis -> Attr c msg
  next v = prop #{const XTK_PROP_NEXT_BUTTON} (VEnum (toC v))

instance HasNext Pager

class HasLast c where
  last :: PagerButtonVis -> Attr c msg
  last v = prop #{const XTK_PROP_LAST_BUTTON} (VEnum (toC v))

instance HasLast Pager

class HasPrefix c where
  prefix :: T.Text -> Attr c msg
  prefix v = prop #{const XTK_PROP_PREFIX} (VStr v)

instance HasPrefix Pager

class HasSuffix c where
  suffix :: T.Text -> Attr c msg
  suffix v = prop #{const XTK_PROP_SUFFIX} (VStr v)

instance HasSuffix Pager

class HasHideends c where
  hideends :: P.Bool -> Attr c msg
  hideends v = prop #{const XTK_PROP_HIDE_ENDS} (VBool v)

instance HasHideends Pager

class HasIconimage c where
  iconimage :: Word64 -> Attr c msg
  iconimage v = prop #{const XTK_PROP_IMAGE_SOURCE} (VRes v)

instance HasIconimage Titlebar

class HasShowback c where
  showback :: P.Bool -> Attr c msg
  showback v = prop #{const XTK_PROP_SHOW_BACK} (VBool v)

instance HasShowback Titlebar

class HasBackdisabled c where
  backdisabled :: P.Bool -> Attr c msg
  backdisabled v = prop #{const XTK_PROP_BACK_DISABLED} (VBool v)

instance HasBackdisabled Titlebar

class HasIntegrate c where
  integrate :: P.Bool -> Attr c msg
  integrate v = prop #{const XTK_PROP_INTEGRATE_WINDOW} (VBool v)

instance HasIntegrate Titlebar

class HasViewport c where
  viewport :: P.Double -> Attr c msg
  viewport v = prop #{const XTK_PROP_VIEWPORT_SIZE} (VF64 v)

instance HasViewport Scrollbar

class HasIndicator c where
  indicator :: ScrollBarIndicator -> Attr c msg
  indicator v = prop #{const XTK_PROP_INDICATOR_MODE} (VEnum (toC v))

instance HasIndicator Scrollbar

class HasDate c where
  date :: P.Int -> Attr c msg
  date v = prop #{const XTK_PROP_DATE} (VI32 (P.fromIntegral v))

instance HasDate Datepicker

instance HasDate Calendar

class HasMinyear c where
  minyear :: P.Int -> Attr c msg
  minyear v = prop #{const XTK_PROP_MIN_YEAR} (VI32 (P.fromIntegral v))

instance HasMinyear Datepicker

class HasMaxyear c where
  maxyear :: P.Int -> Attr c msg
  maxyear v = prop #{const XTK_PROP_MAX_YEAR} (VI32 (P.fromIntegral v))

instance HasMaxyear Datepicker

class HasDayvisible c where
  dayvisible :: P.Bool -> Attr c msg
  dayvisible v = prop #{const XTK_PROP_DAY_VISIBLE} (VBool v)

instance HasDayvisible Datepicker

class HasMonthvisible c where
  monthvisible :: P.Bool -> Attr c msg
  monthvisible v = prop #{const XTK_PROP_MONTH_VISIBLE} (VBool v)

instance HasMonthvisible Datepicker

class HasYearvisible c where
  yearvisible :: P.Bool -> Attr c msg
  yearvisible v = prop #{const XTK_PROP_YEAR_VISIBLE} (VBool v)

instance HasYearvisible Datepicker

class HasDayformat c where
  dayformat :: T.Text -> Attr c msg
  dayformat v = prop #{const XTK_PROP_DAY_FORMAT} (VStr v)

instance HasDayformat Datepicker

class HasMonthformat c where
  monthformat :: T.Text -> Attr c msg
  monthformat v = prop #{const XTK_PROP_MONTH_FORMAT} (VStr v)

instance HasMonthformat Datepicker

class HasYearformat c where
  yearformat :: T.Text -> Attr c msg
  yearformat v = prop #{const XTK_PROP_YEAR_FORMAT} (VStr v)

instance HasYearformat Datepicker

class HasCalendarid c where
  calendarid :: T.Text -> Attr c msg
  calendarid v = prop #{const XTK_PROP_CALENDAR_ID} (VStr v)

instance HasCalendarid Datepicker

class HasOnValue c where
  onValue :: (P.Int -> msg) -> Attr c msg
  onValue f = on #{const XTK_EVENT_VALUE_CHANGED} (HI32 f)

instance HasOnValue Datepicker

instance HasOnValue Timepicker

instance HasOnValue Colorpicker

class HasTime c where
  time :: P.Int -> Attr c msg
  time v = prop #{const XTK_PROP_TIME} (VI32 (P.fromIntegral v))

instance HasTime Timepicker

class HasClock c where
  clock :: Clock -> Attr c msg
  clock v = prop #{const XTK_PROP_CLOCK} (VEnum (toC v))

instance HasClock Timepicker

class HasMindate c where
  mindate :: P.Int -> Attr c msg
  mindate v = prop #{const XTK_PROP_MIN_DATE} (VI32 (P.fromIntegral v))

instance HasMindate Calendar

class HasMaxdate c where
  maxdate :: P.Int -> Attr c msg
  maxdate v = prop #{const XTK_PROP_MAX_DATE} (VI32 (P.fromIntegral v))

instance HasMaxdate Calendar

class HasFirstday c where
  firstday :: P.Int -> Attr c msg
  firstday v = prop #{const XTK_PROP_FIRST_DAY} (VI32 (P.fromIntegral v))

instance HasFirstday Calendar

class HasWeeks c where
  weeks :: P.Int -> Attr c msg
  weeks v = prop #{const XTK_PROP_WEEKS_IN_VIEW} (VI32 (P.fromIntegral v))

instance HasWeeks Calendar

class HasOutofscope c where
  outofscope :: P.Bool -> Attr c msg
  outofscope v = prop #{const XTK_PROP_OUT_OF_SCOPE_ENABLED} (VBool v)

instance HasOutofscope Calendar

class HasTodayhighlighted c where
  todayhighlighted :: P.Bool -> Attr c msg
  todayhighlighted v = prop #{const XTK_PROP_TODAY_HIGHLIGHTED} (VBool v)

instance HasTodayhighlighted Calendar

class HasGrouplabel c where
  grouplabel :: P.Bool -> Attr c msg
  grouplabel v = prop #{const XTK_PROP_GROUP_LABEL_VISIBLE} (VBool v)

instance HasGrouplabel Calendar

class HasDayofweekformat c where
  dayofweekformat :: T.Text -> Attr c msg
  dayofweekformat v = prop #{const XTK_PROP_DAY_OF_WEEK_FORMAT} (VStr v)

instance HasDayofweekformat Calendar

class HasSelecteddates c where
  selecteddates :: [P.Int] -> Attr c msg
  selecteddates v = prop #{const XTK_PROP_SELECTED_DATES} (VBytes (encodeDates v))

instance HasSelecteddates Calendar

class HasBlackoutdates c where
  blackoutdates :: [P.Int] -> Attr c msg
  blackoutdates v = prop #{const XTK_PROP_BLACKOUT_DATES} (VBytes (encodeDates v))

instance HasBlackoutdates Calendar

class HasDensities c where
  densities :: [(P.Int, [Word32])] -> Attr c msg
  densities v = prop #{const XTK_PROP_DENSITY_BARS} (VBytes (encodeDensities v))

instance HasDensities Calendar

class HasOnDate c where
  onDate :: (IndexBoolEvent -> msg) -> Attr c msg
  onDate f = on #{const XTK_EVENT_DATE_SELECT} (HIndexBool f)

instance HasOnDate Calendar

class HasOnVisiblerange c where
  onVisiblerange :: (DateRange -> msg) -> Attr c msg
  onVisiblerange f = on #{const XTK_EVENT_REALIZE} (HDates f)

instance HasOnVisiblerange Calendar

class HasColor c where
  color :: Word32 -> Attr c msg
  color v = prop #{const XTK_PROP_COLOR} (VColor v)

instance HasColor Colorpicker

class HasPrevcolor c where
  prevcolor :: Word32 -> Attr c msg
  prevcolor v = prop #{const XTK_PROP_PREV_COLOR} (VColor v)

instance HasPrevcolor Colorpicker

class HasHasprevcolor c where
  hasprevcolor :: P.Bool -> Attr c msg
  hasprevcolor v = prop #{const XTK_PROP_HAS_PREV_COLOR} (VBool v)

instance HasHasprevcolor Colorpicker

class HasAlpha c where
  alpha :: P.Bool -> Attr c msg
  alpha v = prop #{const XTK_PROP_ALPHA_ENABLED} (VBool v)

instance HasAlpha Colorpicker

class HasMorebutton c where
  morebutton :: P.Bool -> Attr c msg
  morebutton v = prop #{const XTK_PROP_MORE_BUTTON_VISIBLE} (VBool v)

instance HasMorebutton Colorpicker

class HasSpectrumvis c where
  spectrumvis :: P.Bool -> Attr c msg
  spectrumvis v = prop #{const XTK_PROP_SPECTRUM_VISIBLE} (VBool v)

instance HasSpectrumvis Colorpicker

class HasPreviewvis c where
  previewvis :: P.Bool -> Attr c msg
  previewvis v = prop #{const XTK_PROP_COLOR_PREVIEW_VISIBLE} (VBool v)

instance HasPreviewvis Colorpicker

class HasSlidervis c where
  slidervis :: P.Bool -> Attr c msg
  slidervis v = prop #{const XTK_PROP_COLOR_SLIDER_VISIBLE} (VBool v)

instance HasSlidervis Colorpicker

class HasAlphaslidervis c where
  alphaslidervis :: P.Bool -> Attr c msg
  alphaslidervis v = prop #{const XTK_PROP_ALPHA_SLIDER_VISIBLE} (VBool v)

instance HasAlphaslidervis Colorpicker

class HasChannelinputvis c where
  channelinputvis :: P.Bool -> Attr c msg
  channelinputvis v = prop #{const XTK_PROP_CHANNEL_INPUT_VISIBLE} (VBool v)

instance HasChannelinputvis Colorpicker

class HasAlphainputvis c where
  alphainputvis :: P.Bool -> Attr c msg
  alphainputvis v = prop #{const XTK_PROP_ALPHA_INPUT_VISIBLE} (VBool v)

instance HasAlphainputvis Colorpicker

class HasHexinputvis c where
  hexinputvis :: P.Bool -> Attr c msg
  hexinputvis v = prop #{const XTK_PROP_HEX_INPUT_VISIBLE} (VBool v)

instance HasHexinputvis Colorpicker

class HasSpectrum c where
  spectrum :: Spectrum -> Attr c msg
  spectrum v = prop #{const XTK_PROP_SPECTRUM} (VEnum (toC v))

instance HasSpectrum Colorpicker

class HasSpectrumshape c where
  spectrumshape :: SpectrumShape -> Attr c msg
  spectrumshape v = prop #{const XTK_PROP_SPECTRUM_SHAPE} (VEnum (toC v))

instance HasSpectrumshape Colorpicker

class HasMinhue c where
  minhue :: P.Int -> Attr c msg
  minhue v = prop #{const XTK_PROP_MIN_HUE} (VI32 (P.fromIntegral v))

instance HasMinhue Colorpicker

class HasMaxhue c where
  maxhue :: P.Int -> Attr c msg
  maxhue v = prop #{const XTK_PROP_MAX_HUE} (VI32 (P.fromIntegral v))

instance HasMaxhue Colorpicker

class HasMinsat c where
  minsat :: P.Int -> Attr c msg
  minsat v = prop #{const XTK_PROP_MIN_SATURATION} (VI32 (P.fromIntegral v))

instance HasMinsat Colorpicker

class HasMaxsat c where
  maxsat :: P.Int -> Attr c msg
  maxsat v = prop #{const XTK_PROP_MAX_SATURATION} (VI32 (P.fromIntegral v))

instance HasMaxsat Colorpicker

class HasMinval c where
  minval :: P.Int -> Attr c msg
  minval v = prop #{const XTK_PROP_MIN_VALUE} (VI32 (P.fromIntegral v))

instance HasMinval Colorpicker

class HasMaxval c where
  maxval :: P.Int -> Attr c msg
  maxval v = prop #{const XTK_PROP_MAX_VALUE} (VI32 (P.fromIntegral v))

instance HasMaxval Colorpicker

class HasMinw c where
  minw :: P.Float -> Attr c msg
  minw v = prop #{const XTK_PROP_MIN_WIDTH} (VF32 v)

instance HasMinw Colitem

class HasMaxw c where
  maxw :: P.Float -> Attr c msg
  maxw v = prop #{const XTK_PROP_MAX_WIDTH} (VF32 v)

instance HasMaxw Colitem

class HasResizable c where
  resizable :: P.Bool -> Attr c msg
  resizable v = prop #{const XTK_PROP_RESIZABLE} (VBool v)

instance HasResizable Colitem

class HasSort c where
  sort :: SortDirection -> Attr c msg
  sort v = prop #{const XTK_PROP_SORT_DIRECTION} (VEnum (toC v))

instance HasSort Colitem

class HasOnResize c where
  onResize :: (P.Float -> msg) -> Attr c msg
  onResize f = on #{const XTK_EVENT_RESIZE} (HF32 f)

instance HasOnResize Colitem

class HasOnFit c where
  onFit :: msg -> Attr c msg
  onFit m = on #{const XTK_EVENT_FIT} (HValue m)

instance HasOnFit Colitem

class HasOnReorder c where
  onReorder :: (P.Int -> msg) -> Attr c msg
  onReorder f = on #{const XTK_EVENT_REORDER} (HI32 f)

instance HasOnReorder Colitem

class HasSticky c where
  sticky :: P.Bool -> Attr c msg
  sticky v = prop #{const XTK_PROP_IS_STICKY} (VBool v)

instance HasSticky Commandbar

class HasLabels c where
  labels :: LabelPosition -> Attr c msg
  labels v = prop #{const XTK_PROP_DEFAULT_LABEL_POSITION} (VEnum (toC v))

instance HasLabels Commandbar

class HasMore c where
  more :: OverflowButton -> Attr c msg
  more v = prop #{const XTK_PROP_OVERFLOW_BUTTON_VISIBILITY} (VEnum (toC v))

instance HasMore Commandbar

class HasDynamic c where
  dynamic :: P.Bool -> Attr c msg
  dynamic v = prop #{const XTK_PROP_DYNAMIC_OVERFLOW} (VBool v)

instance HasDynamic Commandbar

class HasFlat c where
  flat :: P.Bool -> Attr c msg
  flat v = prop #{const XTK_PROP_FLAT} (VBool v)

instance HasFlat Commandbar

class HasOnOverflowchanging c where
  onOverflowchanging :: (P.Int -> msg) -> Attr c msg
  onOverflowchanging f = on #{const XTK_EVENT_OVERFLOW_CHANGING} (HI32 f)

instance HasOnOverflowchanging Commandbar

class HasLabelpos c where
  labelpos :: ElementLabel -> Attr c msg
  labelpos v = prop #{const XTK_PROP_LABEL_POSITION} (VEnum (toC v))

instance HasLabelpos Appbarbutton

instance HasLabelpos Appbartoggle

class HasOrder c where
  order :: P.Int -> Attr c msg
  order v = prop #{const XTK_PROP_DYNAMIC_OVERFLOW_ORDER} (VI32 (P.fromIntegral v))

instance HasOrder Appbarbutton

instance HasOrder Appbartoggle

instance HasOrder Appbarsep

instance HasOrder Appbarelement

class HasSlot c where
  slot :: NavSlot -> Attr c msg
  slot v = prop #{const XTK_PROP_NAV_SLOT} (VEnum (toC v))

instance HasSlot Navslot

class HasTitleslot c where
  titleslot :: TitleBarSlot -> Attr c msg
  titleslot v = prop #{const XTK_PROP_NAV_SLOT} (VEnum (toC v))

instance HasTitleslot Navslot

class HasSettingsslot c where
  settingsslot :: SettingsSlot -> Attr c msg
  settingsslot v = prop #{const XTK_PROP_NAV_SLOT} (VEnum (toC v))

instance HasSettingsslot Navslot

class HasTipslot c where
  tipslot :: TipSlot -> Attr c msg
  tipslot v = prop #{const XTK_PROP_NAV_SLOT} (VEnum (toC v))

instance HasTipslot Navslot

class HasTransition c where
  transition :: NavTransitionKind -> Attr c msg
  transition v = prop #{const XTK_PROP_FRAME_TRANSITION} (VEnum (toC v))

instance HasTransition Frame

class HasIs_back c where
  is_back :: P.Bool -> Attr c msg
  is_back v = prop #{const XTK_PROP_FRAME_BACK} (VBool v)

instance HasIs_back Frame

class HasPage_key c where
  page_key :: P.Int -> Attr c msg
  page_key v = prop #{const XTK_PROP_FRAME_PAGE_KEY} (VI32 (P.fromIntegral v))

instance HasPage_key Frame

class HasMirrorrtl c where
  mirrorrtl :: P.Bool -> Attr c msg
  mirrorrtl v = prop #{const XTK_PROP_MIRROR_RTL} (VBool v)

instance HasMirrorrtl Fonticon

class HasStroke c where
  stroke :: Word32 -> Attr c msg
  stroke v = prop #{const XTK_PROP_SHAPE_STROKE} (VColor v)

instance HasStroke Rectangle

instance HasStroke Ellipse

instance HasStroke Line

instance HasStroke Polyline

instance HasStroke Polygon

instance HasStroke Path

class HasStrokewidth c where
  strokewidth :: P.Float -> Attr c msg
  strokewidth v = prop #{const XTK_PROP_STROKE_WIDTH} (VF32 v)

instance HasStrokewidth Rectangle

instance HasStrokewidth Ellipse

instance HasStrokewidth Line

instance HasStrokewidth Polyline

instance HasStrokewidth Polygon

instance HasStrokewidth Path

class HasStretch c where
  stretch :: Stretch -> Attr c msg
  stretch v = prop #{const XTK_PROP_SHAPE_STRETCH} (VEnum (toC v))

instance HasStretch Rectangle

instance HasStretch Ellipse

instance HasStretch Line

instance HasStretch Polyline

instance HasStretch Polygon

instance HasStretch Path

class HasStartcap c where
  startcap :: LineCap -> Attr c msg
  startcap v = prop #{const XTK_PROP_STROKE_START_CAP} (VEnum (toC v))

instance HasStartcap Rectangle

instance HasStartcap Ellipse

instance HasStartcap Line

instance HasStartcap Polyline

instance HasStartcap Polygon

instance HasStartcap Path

class HasEndcap c where
  endcap :: LineCap -> Attr c msg
  endcap v = prop #{const XTK_PROP_STROKE_END_CAP} (VEnum (toC v))

instance HasEndcap Rectangle

instance HasEndcap Ellipse

instance HasEndcap Line

instance HasEndcap Polyline

instance HasEndcap Polygon

instance HasEndcap Path

class HasDashcap c where
  dashcap :: LineCap -> Attr c msg
  dashcap v = prop #{const XTK_PROP_STROKE_DASH_CAP} (VEnum (toC v))

instance HasDashcap Rectangle

instance HasDashcap Ellipse

instance HasDashcap Line

instance HasDashcap Polyline

instance HasDashcap Polygon

instance HasDashcap Path

class HasLinejoin c where
  linejoin :: LineJoin -> Attr c msg
  linejoin v = prop #{const XTK_PROP_STROKE_JOIN} (VEnum (toC v))

instance HasLinejoin Rectangle

instance HasLinejoin Ellipse

instance HasLinejoin Line

instance HasLinejoin Polyline

instance HasLinejoin Polygon

instance HasLinejoin Path

class HasMiterlimit c where
  miterlimit :: P.Float -> Attr c msg
  miterlimit v = prop #{const XTK_PROP_STROKE_MITER_LIMIT} (VF32 v)

instance HasMiterlimit Rectangle

instance HasMiterlimit Ellipse

instance HasMiterlimit Line

instance HasMiterlimit Polyline

instance HasMiterlimit Polygon

instance HasMiterlimit Path

class HasDashoffset c where
  dashoffset :: P.Float -> Attr c msg
  dashoffset v = prop #{const XTK_PROP_STROKE_DASH_OFFSET} (VF32 v)

instance HasDashoffset Rectangle

instance HasDashoffset Ellipse

instance HasDashoffset Line

instance HasDashoffset Polyline

instance HasDashoffset Polygon

instance HasDashoffset Path

class HasRx c where
  rx :: P.Float -> Attr c msg
  rx v = prop #{const XTK_PROP_RADIUS_X} (VF32 v)

instance HasRx Rectangle

class HasRy c where
  ry :: P.Float -> Attr c msg
  ry v = prop #{const XTK_PROP_RADIUS_Y} (VF32 v)

instance HasRy Rectangle

class HasFillgrad c where
  fillgrad :: LinearGrad -> Attr c msg
  fillgrad v = prop #{const XTK_PROP_SHAPE_FILL_GRAD} (VBytes (encodeGrad v))

instance HasFillgrad Rectangle

instance HasFillgrad Ellipse

instance HasFillgrad Line

instance HasFillgrad Polyline

instance HasFillgrad Polygon

instance HasFillgrad Path

class HasStrokegrad c where
  strokegrad :: LinearGrad -> Attr c msg
  strokegrad v = prop #{const XTK_PROP_SHAPE_STROKE_GRAD} (VBytes (encodeGrad v))

instance HasStrokegrad Rectangle

instance HasStrokegrad Ellipse

instance HasStrokegrad Line

instance HasStrokegrad Polyline

instance HasStrokegrad Polygon

instance HasStrokegrad Path

class HasDasharray c where
  dasharray :: [P.Float] -> Attr c msg
  dasharray v = prop #{const XTK_PROP_STROKE_DASH_ARRAY} (VBytes (encodeFloats v))

instance HasDasharray Rectangle

instance HasDasharray Ellipse

instance HasDasharray Line

instance HasDasharray Polyline

instance HasDasharray Polygon

instance HasDasharray Path

class HasX1 c where
  x1 :: P.Float -> Attr c msg
  x1 v = prop #{const XTK_PROP_LINE_X1} (VF32 v)

instance HasX1 Line

class HasY1 c where
  y1 :: P.Float -> Attr c msg
  y1 v = prop #{const XTK_PROP_LINE_Y1} (VF32 v)

instance HasY1 Line

class HasX2 c where
  x2 :: P.Float -> Attr c msg
  x2 v = prop #{const XTK_PROP_LINE_X2} (VF32 v)

instance HasX2 Line

class HasY2 c where
  y2 :: P.Float -> Attr c msg
  y2 v = prop #{const XTK_PROP_LINE_Y2} (VF32 v)

instance HasY2 Line

class HasFillrule c where
  fillrule :: FillRule -> Attr c msg
  fillrule v = prop #{const XTK_PROP_FILL_RULE} (VEnum (toC v))

instance HasFillrule Polyline

instance HasFillrule Polygon

class HasPoints c where
  points :: [(P.Float, P.Float)] -> Attr c msg
  points v = prop #{const XTK_PROP_SHAPE_POINTS} (VBytes (encodePoints v))

instance HasPoints Polyline

instance HasPoints Polygon

class HasClickable c where
  clickable :: P.Bool -> Attr c msg
  clickable v = prop #{const XTK_PROP_CLICK_ENABLED} (VBool v)

instance HasClickable Settingscard

class HasActionicon c where
  actionicon :: T.Text -> Attr c msg
  actionicon v = prop #{const XTK_PROP_ACTION_ICON} (VStr v)

instance HasActionicon Settingscard

class HasActiontip c where
  actiontip :: T.Text -> Attr c msg
  actiontip v = prop #{const XTK_PROP_ACTION_TOOLTIP} (VStr v)

instance HasActiontip Settingscard

class HasActionvisible c where
  actionvisible :: P.Bool -> Attr c msg
  actionvisible v = prop #{const XTK_PROP_ACTION_VISIBLE} (VBool v)

instance HasActionvisible Settingscard

class HasAlign c where
  align :: SettingsAlign -> Attr c msg
  align v = prop #{const XTK_PROP_CONTENT_ALIGN} (VEnum (toC v))

instance HasAlign Settingscard

class HasWrapwidth c where
  wrapwidth :: P.Float -> Attr c msg
  wrapwidth v = prop #{const XTK_PROP_WRAP_THRESHOLD} (VF32 v)

instance HasWrapwidth Settingscard

instance HasWrapwidth Settingsexpander

class HasNoiconwidth c where
  noiconwidth :: P.Float -> Attr c msg
  noiconwidth v = prop #{const XTK_PROP_WRAP_NO_ICON_THRESHOLD} (VF32 v)

instance HasNoiconwidth Settingscard

instance HasNoiconwidth Settingsexpander

class HasVirtualItems c where
  virtualItems :: P.Int -> (P.Int -> El msg) -> Attr c msg
  virtualItems = items_

instance HasVirtualItems List

instance HasVirtualItems Listbox

instance HasVirtualItems Gridview

instance HasVirtualItems Repeater

instance HasVirtualItems Itemsview

instance HasVirtualItems Tree

treeItem :: (P.Int -> El msg) -> Attr Tree msg
treeItem = items_ 0

class HasGroups c where
  groups :: [P.Int] -> (P.Int -> El msg) -> Attr c msg
  groups = groups_

instance HasGroups List

instance HasGroups Listbox

instance HasGroups Gridview

instance HasGroups Repeater

instance HasGroups Itemsview
