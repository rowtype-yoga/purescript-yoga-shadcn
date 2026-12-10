-- | Widgets drawn with the font, the way a terminal draws them: a progress bar out of block characters and a braille spinner.
-- | They sit on the character grid like any other text and take its colour.
module ShadCN.Terminal
  ( textProgress
  , textSpinner
  , progressCells
  , spinnerFrames
  ) where

import Prelude hiding (div)

import Data.Array as Array
import Data.Int as Int
import Data.Maybe (fromMaybe)
import Data.String (joinWith)
import Data.String.CodePoints as CodePoints
import Data.Tuple.Nested ((/\))
import Effect.Timer (clearInterval, setInterval)
import Effect.Unsafe (unsafePerformEffect)
import React.Basic (JSX)
import React.Basic.Hooks (component, useEffectOnce, useState)
import React.Basic.Hooks as React
import Yoga.React.DOM (text)
import Yoga.React.DOM.HTML (span)
import Yoga.React.DOM.Internal (CSS, css)

-- | `value` percent of a bar `width` cells wide, like `██████▍░░░`. The last filled cell is drawn in eighths, so the bar moves smoothly.
textProgress :: { value :: Number, width :: Int } -> JSX
textProgress props = span { className: "text-progress", role: "progressbar" }
  [ span { className: "text-progress-filled", style: inCells cells.filled } (text cells.filled)
  , span { className: "text-progress-empty", style: inCells cells.empty } (text cells.empty)
  ]
  where
  cells = progressCells props

-- | Exactly one cell per character, even when the font has no block or braille glyphs and a wider fallback draws them.
inCells :: String -> CSS
inCells characters = css
  { display: "inline-block"
  , width: "calc(" <> show (CodePoints.length characters) <> " * var(--cell-w, 1ch))"
  , overflow: "hidden"
  , verticalAlign: "top"
  , textAlign: "center"
  }

-- | The filled part and the empty part of the bar, together always `width` characters long.
progressCells :: { value :: Number, width :: Int } -> { filled :: String, empty :: String }
progressCells { value, width } = do
  let eighths = Int.round (clamped / 100.0 * Int.toNumber (width * 8))
  let full = eighths / 8
  let partial = eighths `mod` 8
  let partialCells = if partial > 0 then 1 else 0
  { filled: repeat full "█" <> partialBlock partial
  , empty: repeat (width - full - partialCells) "░"
  }
  where
  clamped = max 0.0 (min 100.0 value)
  partialBlock eighths = if eighths == 0 then "" else fromMaybe "" (Array.index partialBlocks (eighths - 1))
  partialBlocks = [ "▏", "▎", "▍", "▌", "▋", "▊", "▉" ]
  repeat n character = joinWith "" (Array.replicate n character)

-- | A braille dot going round, ten frames a second.
textSpinner :: JSX
textSpinner = spinnerComponent {}

spinnerComponent :: {} -> JSX
spinnerComponent = unsafePerformEffect do
  component "TextSpinner" \_ -> React.do
    frame /\ setFrame <- useState 0
    useEffectOnce do
      timer <- setInterval 100 (setFrame \current -> (current + 1) `mod` Array.length spinnerFrames)
      pure (clearInterval timer)
    pure $ span { className: "text-spinner", role: "status", style: inCells "⣾" } (text (fromMaybe "" (Array.index spinnerFrames frame)))

spinnerFrames :: Array String
spinnerFrames = [ "⣾", "⣽", "⣻", "⢿", "⡿", "⣟", "⣯", "⣷" ]
