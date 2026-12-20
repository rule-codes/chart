import SVG

extension Chart.Line {
    struct Area: Sendable {
        let line: Chart.Line
        let band: Chart.Band
        let scale: Chart.Scale
    }
}

extension Chart.Line.Area {
    var count: Int { min(band.lower.count, band.upper.count) }

    var vertices: [W3C.SVG.`2`.SVGGeometry.Point<2>] {
        let upper = (0..<count).map { index in point(index, band.upper[index]) }
        let lower = (0..<count).reversed().map { index in point(index, band.lower[index]) }
        return upper + lower
    }

    func point(_ index: Int, _ value: Double) -> W3C.SVG.`2`.SVGGeometry.Point<2> {
        .init(x: .quantized(Chart.rounded(line.x(index))), y: .quantized(Chart.rounded(scale(value))))
    }
}

extension Chart.Line.Area: SVG.View {
    var body: some SVG.View {
        if count > 1 {
            let vertices = self.vertices
            W3C.SVG.`2`.SVGGeometry.Polygon(vertices[0], vertices[1], vertices[2], remaining: Array(vertices.dropFirst(3))) {
                SVG.title(band.label)
            }
            .attribute("class", "band")
            .attribute("style", band.color.fill + ";fill-opacity:0.35;stroke:none")
        }
    }
}
