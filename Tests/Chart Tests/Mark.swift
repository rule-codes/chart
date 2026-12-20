struct Mark {
    let tag: String
    let attributes: [String: String]
    let title: String?
}

extension Mark {
    static func all(_ tag: String, in svg: String) -> [Mark] {
        let opening = "<\(tag) "
        var marks: [Mark] = []
        var rest = Substring(svg)
        while let start = rest.firstRange(of: opening) {
            let after = rest[start.upperBound...]
            guard let close = after.firstIndex(of: ">") else { break }
            let head = after[..<close]
            let end = "</\(tag)>"
            let body = after[after.index(after: close)...]
            let inner = body.firstRange(of: end).map { body[..<$0.lowerBound] } ?? ""
            marks.append(Mark(tag: tag, attributes: Self.attributes(head), title: Self.title(inner)))
            rest = body
        }
        return marks
    }

    static func attributes(_ head: Substring) -> [String: String] {
        var result: [String: String] = [:]
        var rest = head
        while let equals = rest.firstRange(of: "=\"") {
            let name = rest[..<equals.lowerBound].split(separator: " ").last.map(String.init) ?? ""
            let value = rest[equals.upperBound...]
            guard let quote = value.firstIndex(of: "\"") else { break }
            result[name] = String(value[..<quote])
            rest = value[value.index(after: quote)...]
        }
        return result
    }

    static func title(_ inner: Substring) -> String? {
        guard let start = inner.firstRange(of: "<title>"), let end = inner.firstRange(of: "</title>") else { return nil }
        return String(inner[start.upperBound..<end.lowerBound])
    }

    func number(_ name: String) -> Double? {
        attributes[name].flatMap(Double.init)
    }
}
