class Solution {
    func maximumMinimumPath(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        var parent = Array(0..<(m * n))
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        var cells = [(Int, Int)]()
        for i in 0..<m { for j in 0..<n { cells.append((i, j)) } }
        cells.sort { grid[$0.0][$0.1] > grid[$1.0][$1.1] }
        var open = [Bool](repeating: false, count: m * n)
        let dirs = [(0, 1), (1, 0), (0, -1), (-1, 0)]
        for (i, j) in cells {
            let id = i * n + j
            open[id] = true
            for (di, dj) in dirs {
                let ni = i + di, nj = j + dj
                if ni >= 0 && ni < m && nj >= 0 && nj < n && open[ni * n + nj] {
                    parent[find(id)] = find(ni * n + nj)
                }
            }
            if find(0) == find(m * n - 1) && open[0] && open[m * n - 1] {
                return grid[i][j]
            }
        }
        return -1
    }
}
