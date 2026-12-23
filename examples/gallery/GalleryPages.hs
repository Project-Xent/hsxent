{-# LANGUAGE OverloadedStrings #-}
module GalleryPages (Page (..), Entry (..), entries, aliases) where

import Data.Text (Text)
import Xent (NavKind (..))

data Page
  = PageHome
  | PageSep
  | PageCatBasic
  | PageButton
  | PageSplit
  | PageToggleSplit
  | PageCheckbox
  | PageColorPicker
  | PageCombo
  | PageRadio
  | PageRadioButtons
  | PageRating
  | PageSlider
  | PageToggle
  | PageCatCollections
  | PageFlipview
  | PageGridview
  | PageItemsView
  | PageListview
  | PageListbox
  | PagePullRefresh
  | PageDetails
  | PageTreeView
  | PageCatDatetime
  | PageCalendar
  | PageDatePicker
  | PageTimePicker
  | PageLooping
  | PageCatLayout
  | PageExpander
  | PageSettingsControls
  | PageSplitView
  | PagePager
  | PageScrollBar
  | PageCatMedia
  | PageImage
  | PagePersonPicture
  | PageShapes
  | PageMotion
  | PageCatMenus
  | PageCommandbar
  | PageMenus
  | PageDialog
  | PageTeachingTip
  | PageCatNavigation
  | PageBreadcrumb
  | PageNavigationView
  | PageSegmented
  | PageSelectorBar
  | PageTabview
  | PageCatStatus
  | PageBadge
  | PageInfobar
  | PageProgress
  | PageTooltip
  | PageCatText
  | PageAutosuggest
  | PageNumberbox
  | PageTypography
  | PageTextbox
  | PageCatWindowing
  | PageTitleBar
  | PageMaterials
  | PageDragDrop
  | PageSettings
  deriving (Eq, Ord, Show, Enum, Bounded)

data Entry = Entry
  { entryPage :: Page
  , entryKind :: NavKind
  , entryIcon :: Maybe Text
  , entryLabel :: Maybe Text
  , entryBlurb :: Text
  }

entries :: [Entry]
entries =
  [ Entry PageHome NavKindItem (Just "Home") (Just "Home") ""
  , Entry PageSep NavKindSeparator Nothing Nothing ""
  , Entry PageCatBasic NavKindItem (Just "CheckboxComposite") (Just "Basic input") "Buttons, checkboxes, color picker, combos, radios, ratings, sliders, and switches."
  , Entry PageButton NavKindChild Nothing (Just "Button") ""
  , Entry PageSplit NavKindChild Nothing (Just "SplitButton") ""
  , Entry PageToggleSplit NavKindChild Nothing (Just "ToggleSplitButton") ""
  , Entry PageCheckbox NavKindChild Nothing (Just "CheckBox") ""
  , Entry PageColorPicker NavKindChild Nothing (Just "ColorPicker") ""
  , Entry PageCombo NavKindChild Nothing (Just "ComboBox") ""
  , Entry PageRadio NavKindChild Nothing (Just "RadioButton") ""
  , Entry PageRadioButtons NavKindChild Nothing (Just "RadioButtons") ""
  , Entry PageRating NavKindChild Nothing (Just "RatingControl") ""
  , Entry PageSlider NavKindChild Nothing (Just "Slider") ""
  , Entry PageToggle NavKindChild Nothing (Just "ToggleSwitch") ""
  , Entry PageCatCollections NavKindItem (Just "TiltDown") (Just "Collections") "FlipView, GridView, ItemsView, ListView, ListBox, PullToRefresh, details header, and TreeView."
  , Entry PageFlipview NavKindChild Nothing (Just "FlipView") ""
  , Entry PageGridview NavKindChild Nothing (Just "GridView") ""
  , Entry PageItemsView NavKindChild Nothing (Just "ItemsView") ""
  , Entry PageListview NavKindChild Nothing (Just "ListView") ""
  , Entry PageListbox NavKindChild Nothing (Just "ListBox") ""
  , Entry PagePullRefresh NavKindChild Nothing (Just "PullToRefresh") ""
  , Entry PageDetails NavKindChild Nothing (Just "Details header") ""
  , Entry PageTreeView NavKindChild Nothing (Just "TreeView") ""
  , Entry PageCatDatetime NavKindItem (Just "DateTime") (Just "Date & time") "CalendarView, DatePicker, TimePicker, and the LoopingSelector beneath the pickers."
  , Entry PageCalendar NavKindChild Nothing (Just "CalendarView") ""
  , Entry PageDatePicker NavKindChild Nothing (Just "DatePicker") ""
  , Entry PageTimePicker NavKindChild Nothing (Just "TimePicker") ""
  , Entry PageLooping NavKindChild Nothing (Just "LoopingSelector") ""
  , Entry PageCatLayout NavKindItem (Just "PreviewLink") (Just "Layout & scrolling") "Expander, SettingsCard, SplitView, PagerControl, and ScrollBar."
  , Entry PageExpander NavKindChild Nothing (Just "Expander") ""
  , Entry PageSettingsControls NavKindChild Nothing (Just "SettingsCard & Expander") ""
  , Entry PageSplitView NavKindChild Nothing (Just "SplitView") ""
  , Entry PagePager NavKindChild Nothing (Just "PagerControl") ""
  , Entry PageScrollBar NavKindChild Nothing (Just "ScrollBar") ""
  , Entry PageCatMedia NavKindItem (Just "SlideShow") (Just "Media & motion") "Images decoded through WIC, PersonPicture, vector shapes, Canvas, and motion."
  , Entry PageImage NavKindChild Nothing (Just "Image") ""
  , Entry PagePersonPicture NavKindChild Nothing (Just "PersonPicture") ""
  , Entry PageShapes NavKindChild Nothing (Just "Shapes & Canvas") ""
  , Entry PageMotion NavKindChild Nothing (Just "Motion") ""
  , Entry PageCatMenus NavKindItem (Just "Save") (Just "Menus, dialogs & flyouts") "CommandBar, menus and links, ContentDialog, and TeachingTip."
  , Entry PageCommandbar NavKindChild Nothing (Just "CommandBar") ""
  , Entry PageMenus NavKindChild Nothing (Just "Menus & links") ""
  , Entry PageDialog NavKindChild Nothing (Just "ContentDialog") ""
  , Entry PageTeachingTip NavKindChild Nothing (Just "TeachingTip") ""
  , Entry PageCatNavigation NavKindItem (Just "GlobalNavButton") (Just "Navigation") "BreadcrumbBar, NavigationView, Segmented, SelectorBar, and TabView."
  , Entry PageBreadcrumb NavKindChild Nothing (Just "BreadcrumbBar") ""
  , Entry PageNavigationView NavKindChild Nothing (Just "NavigationView") ""
  , Entry PageSegmented NavKindChild Nothing (Just "Segmented") ""
  , Entry PageSelectorBar NavKindChild Nothing (Just "SelectorBar") ""
  , Entry PageTabview NavKindChild Nothing (Just "TabView") ""
  , Entry PageCatStatus NavKindItem (Just "Info") (Just "Status & info") "InfoBadge, InfoBar, progress, and tooltips."
  , Entry PageBadge NavKindChild Nothing (Just "InfoBadge") ""
  , Entry PageInfobar NavKindChild Nothing (Just "InfoBar") ""
  , Entry PageProgress NavKindChild Nothing (Just "Progress") ""
  , Entry PageTooltip NavKindChild Nothing (Just "ToolTip") ""
  , Entry PageCatText NavKindItem (Just "Font") (Just "Text") "AutoSuggestBox, NumberBox, typography, and TextBox."
  , Entry PageAutosuggest NavKindChild Nothing (Just "AutoSuggestBox") ""
  , Entry PageNumberbox NavKindChild Nothing (Just "NumberBox") ""
  , Entry PageTypography NavKindChild Nothing (Just "Typography") ""
  , Entry PageTextbox NavKindChild Nothing (Just "TextBox") ""
  , Entry PageCatWindowing NavKindItem (Just "TaskView") (Just "Windowing & system") "TitleBar, window materials, and drag and drop."
  , Entry PageTitleBar NavKindChild Nothing (Just "TitleBar") ""
  , Entry PageMaterials NavKindChild Nothing (Just "Materials") ""
  , Entry PageDragDrop NavKindChild Nothing (Just "Drag and drop") ""
  , Entry PageSettings NavKindFooter (Just "Settings") (Just "Settings") ""
  ]

aliases :: [(Page, Text)]
aliases =
  [ (PageTextbox, "PasswordBox")
  , (PageProgress, "ProgressBar")
  , (PageProgress, "ProgressRing")
  , (PageFlipview, "PipsPager")
  , (PageMenus, "HyperlinkButton")
  , (PageMenus, "MenuBar")
  , (PageMenus, "MenuFlyout")
  , (PagePullRefresh, "RefreshContainer")
  , (PageSettingsControls, "SettingsExpander")
  ]
