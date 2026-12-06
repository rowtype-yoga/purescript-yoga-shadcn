-- | Tabs you drive with vim: the triggers sit in a row, so `h` and `l` switch tabs, and `j` goes down into the open tab.
module ShadCN.Vim.Tabs
  ( vimTabsList
  , vimTabsTrigger
  ) where

import Prelude

import React.Basic (JSX)
import ShadCN.Tabs (tabsList, tabsTrigger)
import Yoga.Vim.React (ContainerId, ItemId, vimItemWith, vimRowWith)

vimTabsList :: { id :: ContainerId } -> Array JSX -> JSX
vimTabsList props triggers = vimRowWith props \attributes ->
  tabsList { ref: attributes.ref, "data-vim-container": attributes."data-vim-container" } triggers

-- | Focusing a trigger opens its tab, so moving onto it is enough.
vimTabsTrigger :: { id :: ItemId, value :: String } -> String -> JSX
vimTabsTrigger { id, value } label = vimItemWith { id, menu: mempty } \attributes ->
  tabsTrigger value { ref: attributes.ref, tabIndex: attributes.tabIndex, "data-vim-item": attributes."data-vim-item", hidden: attributes.hidden, className: "outline-none" } label
