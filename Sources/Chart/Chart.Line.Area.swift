import SVG

extension Chart.Line {
    struct Area: Sendable {
        let line: Chart.Line
        let band: Chart.Band
        let scale: Chart.Scale
    }
}

extension Chart.Line.Area {
    var vertices: [W3C.SVG.SVGGeometry.Point<2>] {
        var upper: [W3C.SVG.SVGGeometry.Point<2>] = []
        var lower: [W3C.SVG.SVGGeometry.Point<2>] = []
        upper.reserveCapacity(band.lower.count + band.upper.count)
        lower.reserveCapacity(band.lower.count)
        for (index, (least, most)) in zip(band.lower, band.upper).enumerated() {
            upper.append(point(index, most))
            lower.append(point(index, least))
        }
        upper.append(contentsOf: lower.reversed())
        return upper
    }

    func point(_ index: Int, _ value: Double) -> W3C.SVG.SVGGeometry.Point<2> {
        .init(x: .quantized(Chart.rounded(line.x(index))), y: .quantized(Chart.rounded(scale(value))))
    }
}

extension Chart.Line.Area: SVG.View {
    var body: some SVG.View {
        let vertices = self.vertices
        if vertices.count > 2 {
            W3C.SVG.SVGGeometry.Polygon(vertices[0], vertices[1], vertices[2], remaining: Array(vertices.dropFirst(3))) {
                SVG.title(band.label)
            }
            .attribute("class", "band")
            .attribute("style", band.color.fill + ";fill-opacity:0.35;stroke:none")
        }
    }
}
