-- | Form controls you drive with vim. Put them in a `vimList` and the form is a list: `j` and `k` go from field to field.
-- | `i` or `Enter` go into a text field and `Esc` leaves it, `Enter` toggles a checkbox or a switch and opens a select, where `j`, `k` and `Enter` pick.
module ShadCN.Vim.Form
  ( vimInput
  , vimSelect
  , vimCheckbox
  , vimSwitch
  , Option
  ) where

import Prelude hiding (div)

import Effect (Effect)
import React.Basic (JSX)
import ShadCN.Checkbox (checkbox)
import ShadCN.Input (inputCls)
import ShadCN.Select (select, selectContent, selectItem, selectTrigger, selectValue)
import ShadCN.Switch (switch)
import Yoga.React.DOM (ReactRef)
import Yoga.React.DOM.HTML (div)
import Yoga.Vim.React (ItemAttributes, ItemId, vimItemWith, vimTextField)

type Option = { value :: String, label :: String }

-- | A text field with vim inside, drawn like shadcn's input. `i` or `Enter` go in, `A` or `ciw` go in and edit, `Esc` or `Enter` come back out.
vimInput :: { id :: ItemId, value :: String, placeholder :: String, onChange :: String -> Effect Unit } -> JSX
vimInput props = vimItemWith { id: props.id, menu: mempty } \attributes ->
  div (itemOnly attributes)
    [ div { className: inputCls <> " vim-input" }
        [ vimTextField { value: props.value, onChange: props.onChange, onBlur: mempty, multiline: false, autoFocus: false, placeholder: props.placeholder } ]
    ]

-- | `Enter` opens it, `j` and `k` move through the options, `Enter` picks, `Esc` closes.
vimSelect :: { id :: ItemId, value :: String, options :: Array Option, onChange :: String -> Effect Unit } -> JSX
vimSelect props = vimItemWith { id: props.id, menu: mempty } \attributes ->
  select { value: props.value, onValueChange: props.onChange }
    [ selectTrigger (itemOnly attributes) [ selectValue "" {} ]
    , selectContent {} (props.options <#> \option -> selectItem option.value {} option.label)
    ]

-- | `Enter` ticks it.
vimCheckbox :: { id :: ItemId, checked :: Boolean, onChange :: Boolean -> Effect Unit } -> JSX
vimCheckbox props = vimItemWith { id: props.id, menu: mempty } \attributes ->
  checkbox (toggle attributes props)

-- | `Enter` flips it.
vimSwitch :: { id :: ItemId, checked :: Boolean, onChange :: Boolean -> Effect Unit } -> JSX
vimSwitch props = vimItemWith { id: props.id, menu: mempty } \attributes ->
  switch (toggle attributes props)

type ToggleProps =
  { ref :: ReactRef
  , tabIndex :: Int
  , "data-vim-item" :: String
  , hidden :: Boolean
  , className :: String
  , checked :: Boolean
  , onCheckedChange :: Boolean -> Effect Unit
  }

toggle :: forall r. ItemAttributes -> { checked :: Boolean, onChange :: Boolean -> Effect Unit | r } -> ToggleProps
toggle attributes { checked, onChange } =
  { ref: attributes.ref
  , tabIndex: attributes.tabIndex
  , "data-vim-item": attributes."data-vim-item"
  , hidden: attributes.hidden
  , className: "outline-none"
  , checked
  , onCheckedChange: onChange
  }

-- | The attributes that make an element a vim item, without the `vim-item` class, so shadcn's own styles stay in charge.
itemOnly :: ItemAttributes -> { ref :: ReactRef, tabIndex :: Int, "data-vim-item" :: String, hidden :: Boolean, className :: String }
itemOnly attributes =
  { ref: attributes.ref
  , tabIndex: attributes.tabIndex
  , "data-vim-item": attributes."data-vim-item"
  , hidden: attributes.hidden
  , className: "outline-none"
  }
