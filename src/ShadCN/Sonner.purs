module ShadCN.Sonner where

import Prelude

import Effect (Effect)
import Effect.Uncurried (EffectFn1, runEffectFn1)
import React.Basic (JSX, ReactComponent)
import ShadCN.Internal (mergeProps)
import Yoga.React.DOM.Internal (createElement)

foreign import toaster :: forall r. ReactComponent { | r }

-- | Where toasts appear. Render it once.
sonner :: forall r. { | r } -> JSX
sonner props = createElement toaster (mergeProps {} props) ([] :: Array JSX)

-- | Shows a short message for a few seconds, in the `sonner` on the page.
toast :: String -> Effect Unit
toast = runEffectFn1 toastImpl

foreign import toastImpl :: EffectFn1 String Unit
