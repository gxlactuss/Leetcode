class Solution {
    func countPyramids(_ grid: [[Int]]) -> Int {
        let m = grid.count, n = grid[0].count
        var total = 0
        for rows in [Array((0..<m).reversed()), Array(0..<m)] {
            var prev = [Int](repeating: 0, count: n)
            for r in rows {
                var cur = [Int](repeating: 0, count: n)
                for c in 0..<n where grid[r][c] == 1 {
                    if c > 0 && c < n - 1 {
                        cur[c] = min(prev[c - 1], prev[c], prev[c + 1]) + 1
                    } else {
                        cur[c] = 1
                    }
                    total += cur[c] - 1
                }
                prev = cur
            }
        }
        return total
    }
}
