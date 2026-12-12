class Excel {
    private var values: [[Int]]
    private var formulas: [[[Int: Int]]]

    init(_ height: Int, _ width: Character) {
        let w = Int(width.asciiValue! - 65) + 1
        values = [[Int]](repeating: [Int](repeating: 0, count: w), count: height)
        formulas = [[[Int: Int]]](repeating: [[Int: Int]](repeating: [:], count: w), count: height)
    }

    func set(_ row: Int, _ column: Character, _ val: Int) {
        let r = row - 1
        let c = Int(column.asciiValue! - 65)
        formulas[r][c] = [:]
        values[r][c] = val
    }

    func get(_ row: Int, _ column: Character) -> Int {
        var cache = [Int: Int]()
        return evaluate(row - 1, Int(column.asciiValue! - 65), &cache)
    }

    func sum(_ row: Int, _ column: Character, _ numbers: [String]) -> Int {
        let r = row - 1
        let c = Int(column.asciiValue! - 65)
        var formula = [Int: Int]()
        for s in numbers {
            let parts = s.split(separator: ":").map(String.init)
            let a = parse(parts[0])
            let b = parts.count > 1 ? parse(parts[1]) : a
            for i in a.0...b.0 {
                for j in a.1...b.1 {
                    formula[i * 26 + j, default: 0] += 1
                }
            }
        }
        formulas[r][c] = formula
        var cache = [Int: Int]()
        let result = evaluate(r, c, &cache)
        values[r][c] = result
        return result
    }

    private func parse(_ s: String) -> (Int, Int) {
        let chars = Array(s.utf8)
        let col = Int(chars[0]) - 65
        let row = Int(String(s.dropFirst()))! - 1
        return (row, col)
    }

    private func evaluate(_ r: Int, _ c: Int, _ cache: inout [Int: Int]) -> Int {
        if formulas[r][c].isEmpty { return values[r][c] }
        let key = r * 26 + c
        if let v = cache[key] { return v }
        var total = 0
        for (k, count) in formulas[r][c] {
            total += count * evaluate(k / 26, k % 26, &cache)
        }
        cache[key] = total
        return total
    }
}
