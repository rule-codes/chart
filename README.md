# chart

Draws charts from plain values as static SVG, with no script: line, column and bar charts for a page.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/chart", branch: "main")`
- `.product(name: "Chart", package: "chart")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Chart` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Chart

- `Chart` (enum)
- `Chart.Axis` (struct)
- `Chart.Axis.Edge` (enum)
- `Chart.Band` (struct)
- `Chart.Bar` (struct)
- `Chart.Color` (enum)
- `Chart.Column` (struct)
- `Chart.Entry` (struct)
- `Chart.Frame` (struct)
- `Chart.Line` (struct)
- `Chart.Scale` (struct)
- `Chart.Scale.Extent` (struct)
- `Chart.Series` (struct)
