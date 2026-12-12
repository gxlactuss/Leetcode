class Solution {
    func numEnclaves(_ grid: [[Int]]) -> Int {
        var grid = grid
        let m = grid.count
        let n = grid[0].count
        var stack = [(Int, Int)]()
        for i in 0..<m {
            for j in 0..<n where (i == 0 || j == 0 || i == m - 1 || j == n - 1) && grid[i][j] == 1 {
                grid[i][j] = 0
                stack.append((i, j))
            }
        }
        let directions = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        while let (i, j) = stack.popLast() {
            for (di, dj) in directions {
                let r = i + di
                let c = j + dj
                if r >= 0 && r < m && c >= 0 && c < n && grid[r][c] == 1 {
                    grid[r][c] = 0
                    stack.append((r, c))
                }
            }
        }
        return grid.reduce(0) { $0 + $1.reduce(0, +) }
    }
}
