class Solution {
    func numDistinctIslands2(_ grid: [[Int]]) -> Int {
        let m = grid.count
        let n = grid[0].count
        var seen = [[Bool]](repeating: [Bool](repeating: false, count: n), count: m)
        var shapes = Set<String>()
        for i in 0..<m {
            for j in 0..<n where grid[i][j] == 1 && !seen[i][j] {
                var cells = [(Int, Int)]()
                var stack = [(i, j)]
                seen[i][j] = true
                while let (r, c) = stack.popLast() {
                    cells.append((r, c))
                    for (dr, dc) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
                        let nr = r + dr
                        let nc = c + dc
                        if nr >= 0 && nr < m && nc >= 0 && nc < n && grid[nr][nc] == 1 && !seen[nr][nc] {
                            seen[nr][nc] = true
                            stack.append((nr, nc))
                        }
                    }
                }
                shapes.insert(canonical(cells))
            }
        }
        return shapes.count
    }

    private func canonical(_ cells: [(Int, Int)]) -> String {
        var best = ""
        for t in 0..<8 {
            var moved = cells.map { (x, y) -> (Int, Int) in
                switch t {
                case 0: return (x, y)
                case 1: return (x, -y)
                case 2: return (-x, y)
                case 3: return (-x, -y)
                case 4: return (y, x)
                case 5: return (y, -x)
                case 6: return (-y, x)
                default: return (-y, -x)
                }
            }
            moved.sort { $0.0 != $1.0 ? $0.0 < $1.0 : $0.1 < $1.1 }
            let ox = moved[0].0
            let oy = moved[0].1
            let key = moved.map { "\($0.0 - ox),\($0.1 - oy)" }.joined(separator: ";")
            if best.isEmpty || key < best { best = key }
        }
        return best
    }
}
