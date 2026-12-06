module ShadCN.Popover where

import React.Basic (JSX)
import ShadCN.Internal (mergeProps)
import Yoga.React.DOM.Internal (class IsJSX, createElement)
import ShadCN.Radix as Radix

popover :: forall r kids. IsJSX kids => { | r } -> kids -> JSX
popover props = createElement Radix.popoverRoot (mergeProps {} props)

popoverTrigger :: forall r kids. IsJSX kids => { | r } -> kids -> JSX
popoverTrigger props = createElement Radix.popoverTrigger (mergeProps {} props)

-- | Where the popover points to when it has no trigger, e.g. a spot on the page.
popoverAnchor :: forall r kids. IsJSX kids => { | r } -> kids -> JSX
popoverAnchor props = createElement Radix.popoverAnchor (mergeProps {} props)

popoverContent :: forall r kids. IsJSX kids => { | r } -> kids -> JSX
popoverContent props kids = createElement Radix.popoverPortal {}
  [ createElement Radix.popoverContent (mergeProps { className: "bg-popover text-popover-foreground data-[state=open]:animate-in data-[state=closed]:animate-out data-[state=closed]:fade-out-0 data-[state=open]:fade-in-0 data-[state=closed]:zoom-out-95 data-[state=open]:zoom-in-95 z-50 w-72 rounded-md border p-4 shadow-md outline-hidden", sideOffset: 4 } props) kids ]
