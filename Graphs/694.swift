class Solution {
    func numDistinctIslands(_ grid: [[Int]]) -> Int {
        let rows = grid.count
        let cols = grid[0].count
        var grid = grid
        var shapes = Set<[[Int]]>()

        func dfs(_ r: Int, _ c: Int, _ r0: Int, _ c0: Int, _ shape: inout [[Int]]) {
            if r < 0 || r >= rows || c < 0 || c >= cols || grid[r][c] != 1 { return }
            grid[r][c] = 0
            shape.append([r - r0, c - c0])
            dfs(r + 1, c, r0, c0, &shape)
            dfs(r - 1, c, r0, c0, &shape)
            dfs(r, c + 1, r0, c0, &shape)
            dfs(r, c - 1, r0, c0, &shape)
        }

        for r in 0..<rows {
            for c in 0..<cols where grid[r][c] == 1 {
                var shape = [[Int]]()
                dfs(r, c, r, c, &shape)
                shapes.insert(shape)
            }
        }
        return shapes.count
    }
}
