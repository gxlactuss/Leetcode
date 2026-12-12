class Solution {
    func hasPath(_ maze: [[Int]], _ start: [Int], _ destination: [Int]) -> Bool {
        let m = maze.count
        let n = maze[0].count
        var visited = [[Bool]](repeating: [Bool](repeating: false, count: n), count: m)
        var stack = [(start[0], start[1])]
        visited[start[0]][start[1]] = true
        while let (r, c) = stack.popLast() {
            if r == destination[0] && c == destination[1] { return true }
            for (dr, dc) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
                var nr = r
                var nc = c
                while nr + dr >= 0 && nr + dr < m && nc + dc >= 0 && nc + dc < n && maze[nr + dr][nc + dc] == 0 {
                    nr += dr
                    nc += dc
                }
                if !visited[nr][nc] {
                    visited[nr][nc] = true
                    stack.append((nr, nc))
                }
            }
        }
        return false
    }
}
