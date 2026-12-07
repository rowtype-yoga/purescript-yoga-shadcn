-- | Stories are browsed with the yoga-stories CLI; this runs the specs.
module Test.Main where

import Prelude

import Effect (Effect)
import Test.ShadCN.TerminalSpec as TerminalSpec
import Test.Spec.Reporter (consoleReporter)
import Test.Spec.Runner.Node (runSpecAndExitProcess)

main :: Effect Unit
main = runSpecAndExitProcess [ consoleReporter ] do
  TerminalSpec.spec
