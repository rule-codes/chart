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
