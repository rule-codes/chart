import Testing

@testable import Chart

extension Chart.Line {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Chart.Line.Test.Unit {
    @Test
    func `Each point of each series is a circle at its value`() {
        let line = Chart.Line(
            labels: ["Mon", "Tue", "Wed", "Thu"],
            series: [
                Chart.Series("created", [3, 8, 5, 12]),
                Chart.Series("landed", [1, 4, 6, 9], color: .ok),
            ],
            band: Chart.Band("gap", lower: [1, 4, 5, 9], upper: [3, 8, 6, 12])
        )
        let svg = String(line)
        let circles = Mark.all("circle", in: svg)
        #expect(circles.count == 8)
        let scale = line.scale
        var position = 0
        for series in line.series {
            for (index, value) in series.values.enumerated() {
                let circle = circles[position]
                #expect(abs((circle.number("cy") ?? .nan) - scale(value)) < 0.02)
                #expect(abs((circle.number("cx") ?? .nan) - line.x(index)) < 0.02)
                #expect(circle.title == "\(series.label), \(line.labels[index]): \(Chart.Scale.text(value))")
                #expect(circle.attributes["style"] == "fill:\(series.color.reference)")
                position += 1
            }
        }
        #expect(Mark.all("polyline", in: svg).map(\.title) == ["created", "landed"])
        let band = Mark.all("polygon", in: svg)
        #expect(band.count == 1)
        #expect(band.first?.title == "gap")
        #expect(band.first?.attributes["points"]?.split(separator: " ").count == 8)
        #expect(!svg.contains("<script"))
    }

    @Test
    func `Ticks cover the values and draw one gridline each`() {
        let line = Chart.Line(labels: ["a", "b"], series: [Chart.Series("s", [0, 12])])
        let scale = line.scale
        #expect(scale.ticks.first == 0)
        #expect((scale.ticks.last ?? 0) >= 12)
        let lines = Mark.all("line", in: String(line))
        #expect(lines.count == scale.ticks.count)
        for (line, tick) in zip(lines, scale.ticks) {
            #expect(abs((line.number("y1") ?? .nan) - scale(tick)) < 0.02)
        }
    }
}

extension Chart.Column {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Chart.Column.Test.Unit {
    @Test
    func `Each value is a bar from zero to its value`() {
        let column = Chart.Column(
            labels: ["18 Dec", "19 Dec", "20 Dec"],
            series: [
                Chart.Series("landed", [10, 20, 30], color: .ok),
                Chart.Series("withdrawn", [2, 0, 5], color: .warn),
            ]
        )
        let rects = Mark.all("rect", in: String(column))
        #expect(rects.count == 6)
        let scale = column.scale
        var position = 0
        for (offset, series) in column.series.enumerated() {
            for (index, value) in series.values.enumerated() {
                let rect = rects[position]
                let height = rect.number("height") ?? .nan
                let y = rect.number("y") ?? .nan
                #expect(abs(y - scale(value)) < 0.02)
                #expect(abs(y + height - scale(0)) < 0.02)
                #expect(abs((rect.number("x") ?? .nan) - column.x(group: index, series: offset)) < 0.02)
                #expect(rect.title == "\(series.label), \(column.labels[index]): \(Chart.Scale.text(value))")
                #expect(rect.attributes["style"] == "fill:\(series.color.reference)")
                position += 1
            }
        }
    }
}

extension Chart.Bar {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Chart.Bar.Test.Unit {
    @Test
    func `Each entry is a bar with its value as a label`() {
        let bar = Chart.Bar(
            entries: [
                Chart.Entry("question readme-family", 67),
                Chart.Entry("question toolchain", 9),
                Chart.Entry("question lint", 5.5),
            ],
            color: .ok
        )
        let svg = String(bar)
        let rects = Mark.all("rect", in: svg)
        #expect(rects.count == 3)
        let scale = bar.scale
        let values = Mark.all("text", in: svg).filter { $0.attributes["class"] == "value" }
        #expect(values.count == 3)
        for (index, entry) in bar.entries.enumerated() {
            let rect = rects[index]
            #expect(abs((rect.number("y") ?? .nan) - (bar.frame.upper + bar.row * (Double(index) + 0.15))) < 0.02)
            #expect(abs((rect.number("height") ?? .nan) - bar.row * 0.7) < 0.02)
            #expect(rect.attributes["style"] == "fill:\(bar.color.reference)")
            #expect(abs((rect.number("x") ?? .nan) - scale(0)) < 0.02)
            #expect(abs((rect.number("width") ?? .nan) - (scale(entry.value) - scale(0))) < 0.02)
            #expect(rect.title == "\(entry.label): \(Chart.Scale.text(entry.value))")
            #expect(svg.contains(">\(Chart.Scale.text(entry.value))</text>"))
        }
        #expect(Chart.Scale.text(5.5) == "5.5")
        #expect(Chart.Scale.text(67) == "67")
    }
}

extension Chart.Line.Test.Unit {
    @Test
    func `A line chart is exactly this SVG`() {
        let line = Chart.Line(
            labels: ["a", "b"],
            series: [Chart.Series("s", [2, -1, 4])],
            band: Chart.Band("gap", lower: [1, 2], upper: [3, 4, 5])
        )
        #expect(
            String(line) == #"""
                <svg role="img" font-size="11" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240">\#
                <g class="axis">\#
                <line style="stroke:var(--line, currentColor)" y2="212" x2="624" y1="212" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="216" x="42">-2</text>\#
                <line style="stroke:var(--soft, currentColor)" y2="162" x2="624" y1="162" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="166" x="42">0</text>\#
                <line style="stroke:var(--line, currentColor)" y2="112" x2="624" y1="112" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="116" x="42">2</text>\#
                <line style="stroke:var(--line, currentColor)" y2="62" x2="624" y1="62" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="66" x="42">4</text>\#
                <line style="stroke:var(--line, currentColor)" y2="12" x2="624" y1="12" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="16" x="42">6</text>\#
                </g><g class="labels">\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="230" x="48">a</text>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="230" x="336">b</text>\#
                </g><polygon class="band" style="fill:var(--faint, currentColor);fill-opacity:0.35;stroke:none" points="48,87 336,62 336,112 48,137"><title>gap</title></polygon>\#
                <g class="series">\#
                <polyline style="stroke:var(--accent, currentColor);stroke-width:2;fill:none" points="48,112 336,187 624,62"><title>s</title></polyline>\#
                <circle style="fill:var(--accent, currentColor)" r="3" cy="112" cx="48"><title>s, a: 2</title></circle>\#
                <circle style="fill:var(--accent, currentColor)" r="3" cy="187" cx="336"><title>s, b: -1</title></circle>\#
                <circle style="fill:var(--accent, currentColor)" r="3" cy="62" cx="624"><title>s, : 4</title></circle>\#
                </g></svg>
                """#
        )
    }

    @Test
    func `A band of one point draws no area`() {
        let line = Chart.Line(labels: ["a"], series: [], band: Chart.Band("gap", lower: [1], upper: [3]))
        #expect(Mark.all("polygon", in: String(line)).isEmpty)
        #expect(line.scale.upper >= 3)
    }

    @Test
    func `The scale holds both edges of the band`() {
        let line = Chart.Line(
            labels: ["a", "b"],
            series: [Chart.Series("s", [1, 2])],
            band: Chart.Band("gap", lower: [-20, 0], upper: [2, 20])
        )
        #expect(line.scale.lower == -20)
        #expect(line.scale.upper == 20)
    }

    @Test
    func `A single point stands in the middle`() {
        let line = Chart.Line(labels: ["a"], series: [Chart.Series("s", [3])])
        #expect(line.count == 1)
        #expect(Mark.all("circle", in: String(line)).map { $0.number("cx") } == [336])
    }

    @Test
    func `The longest series sets the number of points`() {
        let line = Chart.Line(labels: ["a"], series: [Chart.Series("s", [3, 4, 5]), Chart.Series("t", [3, 4])])
        #expect(line.count == 3)
        #expect(Chart.Line(labels: ["a", "b"], series: [Chart.Series("s", [3])]).count == 2)
    }
}

extension Chart.Column.Test.Unit {
    @Test
    func `A column chart is exactly this SVG`() {
        let column = Chart.Column(
            labels: ["a", "b"],
            series: [Chart.Series("s", [2, -1, 4]), Chart.Series("t", [1])]
        )
        #expect(
            String(column) == #"""
                <svg role="img" font-size="11" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240">\#
                <g class="axis">\#
                <line style="stroke:var(--line, currentColor)" y2="212" x2="624" y1="212" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="216" x="42">-1</text>\#
                <line style="stroke:var(--soft, currentColor)" y2="172" x2="624" y1="172" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="176" x="42">0</text>\#
                <line style="stroke:var(--line, currentColor)" y2="132" x2="624" y1="132" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="136" x="42">1</text>\#
                <line style="stroke:var(--line, currentColor)" y2="92" x2="624" y1="92" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="96" x="42">2</text>\#
                <line style="stroke:var(--line, currentColor)" y2="52" x2="624" y1="52" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="56" x="42">3</text>\#
                <line style="stroke:var(--line, currentColor)" y2="12" x2="624" y1="12" x1="48"/>\#
                <text text-anchor="end" style="fill:var(--soft, currentColor)" y="16" x="42">4</text>\#
                </g><g class="labels">\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="230" x="144">a</text>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="230" x="336">b</text>\#
                </g><g class="series">\#
                <rect style="fill:var(--accent, currentColor)" height="80" width="76.8" y="92" x="67.19999999999999"><title>s, a: 2</title></rect>\#
                <rect style="fill:var(--accent, currentColor)" height="40" width="76.80000000000001" y="172" x="259.20000000000005"><title>s, b: -1</title></rect>\#
                <rect style="fill:var(--accent, currentColor)" height="160" width="76.80000000000001" y="12" x="451.20000000000005"><title>s, : 4</title></rect>\#
                </g><g class="series">\#
                <rect style="fill:var(--accent, currentColor)" height="40" width="76.80000000000001" y="132" x="144"><title>t, a: 1</title></rect>\#
                </g></svg>
                """#
        )
    }

    @Test
    func `The longest series sets the number of groups`() {
        let column = Chart.Column(labels: ["a"], series: [Chart.Series("s", [3, 4, 5]), Chart.Series("t", [3, 4])])
        #expect(column.count == 3)
        #expect(Chart.Column(labels: ["a", "b"], series: [Chart.Series("s", [3])]).count == 2)
    }

    @Test
    func `A chart without labels and series has one empty group`() {
        let column = Chart.Column(labels: [], series: [])
        #expect(column.count == 0)
        #expect(column.group == 576)
        #expect(abs(column.width - 460.8) < 1e-9)
    }
}

extension Chart.Bar.Test.Unit {
    @Test
    func `A bar chart is exactly this SVG`() {
        let bar = Chart.Bar(entries: [Chart.Entry("a", 2), Chart.Entry("b", -1)])
        #expect(
            String(bar) == #"""
                <svg role="img" font-size="11" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 240">\#
                <g class="axis">\#
                <line style="stroke:var(--line, currentColor)" y2="212" x2="120" y1="12" x1="120"/>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="228" x="120">-1</text>\#
                <line style="stroke:var(--soft, currentColor)" y2="212" x2="274.67" y1="12" x1="274.67"/>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="228" x="274.67">0</text>\#
                <line style="stroke:var(--line, currentColor)" y2="212" x2="429.33" y1="12" x1="429.33"/>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="228" x="429.33">1</text>\#
                <line style="stroke:var(--line, currentColor)" y2="212" x2="584" y1="12" x1="584"/>\#
                <text text-anchor="middle" style="fill:var(--soft, currentColor)" y="228" x="584">2</text>\#
                </g><g class="entry">\#
                <text text-anchor="end" style="fill:var(--ink, currentColor)" y="66" x="114">a</text>\#
                <rect style="fill:var(--accent, currentColor)" height="70" width="309.33" y="27" x="274.6700000000001"><title>a: 2</title></rect>\#
                <text class="value" style="fill:var(--soft, currentColor)" y="66" x="588">2</text>\#
                </g><g class="entry">\#
                <text text-anchor="end" style="fill:var(--ink, currentColor)" y="166" x="114">b</text>\#
                <rect style="fill:var(--accent, currentColor)" height="70" width="154.66999999999996" y="127" x="120"><title>b: -1</title></rect>\#
                <text class="value" style="fill:var(--soft, currentColor)" y="166" x="278.67">-1</text>\#
                </g></svg>
                """#
        )
    }

    @Test
    func `A chart without entries has one empty row`() {
        let bar = Chart.Bar(entries: [])
        #expect(bar.row == 200)
        #expect(Mark.all("rect", in: String(bar)).isEmpty)
    }
}

extension Chart.Scale {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension Chart.Scale.Test.Unit {
    @Test(
        arguments: [
            (0, 0, [0, 1]),
            (0, 1, [0, 0.2, 0.4, 0.6, 0.8, 1]),
            (0, 5, [0, 1, 2, 3, 4, 5]),
            (0, 10, [0, 2, 4, 6, 8, 10]),
            (0, 12, [0, 5, 10, 15]),
            (-3, 12, [-5, 0, 5, 10, 15]),
            (0, 30, [0, 10, 20, 30]),
            (0, 0.7, [0, 0.2, 0.4, 0.6, 0.8]),
            (0, 1e-10, [0, 2e-11, 4e-11, 6e-11, 8e-11, 1e-10]),
        ] as [(Double, Double, [Double])]
    )
    func `Ticks are round numbers around the values`(least: Double, most: Double, ticks: [Double]) {
        let scale = Chart.Scale(least, most)
        #expect(scale.ticks == ticks)
        #expect(scale(scale.lower) == 0)
        #expect(scale(scale.upper) == 100)
    }

    @Test(arguments: [1, 7, 1234.5, 0.003, 6e-7, 9.9e15, 3e100])
    func `Each tick is one step above the last, from the lower end to the upper`(size: Double) {
        for part in stride(from: -1.0, through: 1, by: 0.0625) {
            let scale = Chart.Scale(min(0, part * size), max(0, part * size, size / 3))
            let ticks = scale.ticks
            #expect(abs((ticks.last ?? .nan) - scale.upper) <= 1e-9 * scale.step)
            for (index, tick) in ticks.enumerated() {
                #expect(abs(tick - (scale.lower + Double(index) * scale.step)) <= 1e-9 * scale.step)
            }
        }
    }

    @Test
    func `A negative zero is written as 0`() {
        #expect(Chart.Scale.text(-0.0) == "0")
    }

    @Test
    func `Values that are not finite leave the extent as it is`() {
        var extent = Chart.Scale.Extent()
        extent.include([3, .infinity, -2, -.infinity, .nan])
        #expect(extent.least == -2)
        #expect(extent.most == 3)
    }
}

extension Chart.Scale.Test.`Edge Case` {
    @Test(
        arguments: [
            (-1e308, 1e308),
            (0, 1.7e308),
            (-1.7e308, 0),
            (-Double.greatestFiniteMagnitude, .greatestFiniteMagnitude),
            (0, .leastNonzeroMagnitude),
            (-.leastNonzeroMagnitude, 0),
            (0, 1e-307),
        ] as [(Double, Double)]
    )
    func `The largest and the smallest numbers have a scale`(least: Double, most: Double) {
        let scale = Chart.Scale(least, most)
        #expect(scale.step > 0)
        #expect(scale.lower.isFinite)
        #expect(scale.upper.isFinite)
        #expect(scale.lower <= least)
        #expect(scale.upper >= most)
        #expect((2...12).contains(scale.ticks.count))
        #expect(scale.ticks.contains(0))
        #expect(scale.ticks.map { scale($0) }.allSatisfy { (-1e-9...100.000000001).contains($0) })
        #expect(zip(scale.ticks, scale.ticks.dropFirst()).allSatisfy(<))
        #expect(scale(least) >= 0)
        #expect(scale(most) <= 100)
        #expect(scale(least) < scale(most))
    }

    @Test
    func `Zero is halfway between the two largest numbers`() {
        let scale = Chart.Scale(-.greatestFiniteMagnitude, .greatestFiniteMagnitude)
        #expect(scale(-.greatestFiniteMagnitude) == 0)
        #expect(scale(0) == 50)
        #expect(scale(.greatestFiniteMagnitude) == 100)
    }
}

extension Chart.Scale {
    fileprivate init(_ least: Double, _ most: Double) {
        var extent = Extent()
        extent.include([least, most])
        self.init(extent: extent, from: 0, to: 100)
    }
}

extension Chart.Color {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Chart.Color.Test.Unit {
    @Test(arguments: Chart.Color.allCases)
    func `A color is the page's variable of its name, else the current color`(color: Chart.Color) {
        #expect(color.fill == "fill:var(--\(color.rawValue), currentColor)")
        #expect(color.stroke == "stroke:var(--\(color.rawValue), currentColor)")
    }
}

extension Chart.Frame {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension Chart.Frame.Test.Unit {
    @Test
    func `The plot stands between the margins`() {
        let frame = Chart.Frame(width: 100, height: 80, top: 5, trailing: 10, bottom: 15, leading: 20)
        #expect(frame.left == 20)
        #expect(frame.right == 90)
        #expect(frame.upper == 5)
        #expect(frame.lower == 65)
    }

    @Test
    func `Margins larger than the frame leave an empty plot`() {
        let frame = Chart.Frame(width: 10, height: 10, top: 12, trailing: 16, bottom: 28, leading: 48)
        #expect(frame.right == frame.left)
        #expect(frame.lower == frame.upper)
    }
}
