-- | Tables you drive with vim: `j` and `k` move between rows, `dd`, `yy` and `p` reach the body's `dispatch`, `f` hints reach every row.
module ShadCN.Vim.Table
  ( vimTableBody
  , vimTableRow
  ) where

import React.Basic (JSX)
import ShadCN.Table (tableBody, tableRow)
import Yoga.Vim.Menu (Menu)
import Yoga.Vim.React (ContainerId, Dispatch, ItemId, vimItemWith, vimListWith)

vimTableBody :: { id :: ContainerId, dispatch :: Dispatch } -> Array JSX -> JSX
vimTableBody props rows = vimListWith props \attributes ->
  tableBody { ref: attributes.ref, "data-vim-container": attributes."data-vim-container" } rows

-- | Its `menu` appears under `SPC m` while the row has focus.
vimTableRow :: { id :: ItemId, menu :: Menu } -> Array JSX -> JSX
vimTableRow props cells = vimItemWith props \attributes ->
  tableRow { ref: attributes.ref, tabIndex: attributes.tabIndex, "data-vim-item": attributes."data-vim-item", hidden: attributes.hidden, className: "outline-none" } cells
