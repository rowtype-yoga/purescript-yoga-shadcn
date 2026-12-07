module Test.ShadCN.TerminalSpec (spec) where

import Prelude

import Data.String.CodePoints as CodePoints
import ShadCN.Terminal (progressCells)
import Test.Spec (Spec, describe, it)
import Test.Spec.Assertions (shouldEqual)

spec :: Spec Unit
spec = describe "textProgress" do
  it "fills whole cells with full blocks" do
    progressCells { value: 50.0, width: 10 } `shouldEqual` { filled: "█████", empty: "░░░░░" }

  it "draws the last filled cell in eighths" do
    progressCells { value: 64.0, width: 10 } `shouldEqual` { filled: "██████▍", empty: "░░░" }

  it "is empty at nothing and full at a hundred" do
    progressCells { value: 0.0, width: 4 } `shouldEqual` { filled: "", empty: "░░░░" }
    progressCells { value: 100.0, width: 4 } `shouldEqual` { filled: "████", empty: "" }

  it "stays inside the bar when the value is out of range" do
    progressCells { value: 140.0, width: 4 } `shouldEqual` { filled: "████", empty: "" }
    progressCells { value: -5.0, width: 4 } `shouldEqual` { filled: "", empty: "░░░░" }

  it "is always as wide as asked" do
    let cells = progressCells { value: 37.0, width: 24 }
    CodePoints.length (cells.filled <> cells.empty) `shouldEqual` 24
