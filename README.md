# chart

Use this package when you draw a chart from plain values as a static SVG, with no script. Start from `Chart`: `Chart.Line` draws one or more `Chart.Series` over labels, with an optional `Chart.Band` filled between a lower and an upper row of values; `Chart.Column` draws grouped vertical bars, one bar per series in each label's group; `Chart.Bar` draws one horizontal bar per `Chart.Entry`, with its label before it and its value after it. Each is an `SVG.View`: `String(Chart.Bar(entries: [Chart.Entry("open", 12)]))` gives the SVG document. `Chart.Scale` maps values to positions and chooses the ticks; `Chart.Axis` draws them as gridlines with their values. To put a chart inside an HTML page, use the `HTML.Drawing` view of html. If you only need SVG elements, use svg.

## Laws

- Every mark carries a `title` element with its series' or entry's label and its value, so a browser shows them on hover.
- Colours are the names of the page theme's palette (`Chart.Color`: ink, soft, faint, line, accent, ok, warn), written as CSS variables with `currentColor` as fallback, so a chart in a page follows its light and dark theme.
- A value scale always includes zero and ends on whole steps of 1, 2 or 5 times a power of ten. A bar runs from zero to its value, also for a negative value.
- Points of a line are spread evenly from the leading to the trailing edge of the plot; a single point is in the middle.
- A band is drawn only when its lower and upper rows have at least two values each; extra values of the longer row are left out.
