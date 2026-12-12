class NumMatrix {
    private var matrix: [[Int]]
    private var tree: [[Int]]
    private let rows: Int
    private let cols: Int

    init(_ matrix: [[Int]]) {
        rows = matrix.count
        cols = matrix[0].count
        self.matrix = [[Int]](repeating: [Int](repeating: 0, count: cols), count: rows)
        tree = [[Int]](repeating: [Int](repeating: 0, count: cols + 1), count: rows + 1)
        for i in 0..<rows {
            for j in 0..<cols {
                update(i, j, matrix[i][j])
            }
        }
    }

    func update(_ row: Int, _ col: Int, _ val: Int) {
        let delta = val - matrix[row][col]
        matrix[row][col] = val
        var i = row + 1
        while i <= rows {
            var j = col + 1
            while j <= cols {
                tree[i][j] += delta
                j += j & -j
            }
            i += i & -i
        }
    }

    func sumRegion(_ row1: Int, _ col1: Int, _ row2: Int, _ col2: Int) -> Int {
        prefix(row2 + 1, col2 + 1) - prefix(row1, col2 + 1) - prefix(row2 + 1, col1) + prefix(row1, col1)
    }

    private func prefix(_ row: Int, _ col: Int) -> Int {
        var total = 0
        var i = row
        while i > 0 {
            var j = col
            while j > 0 {
                total += tree[i][j]
                j -= j & -j
            }
            i -= i & -i
        }
        return total
    }
}
