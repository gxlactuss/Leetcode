class Solution {
    func shortestDistance(_ grid: [[Int]]) -> Int {
        let m = grid.count
        let n = grid[0].count
        var dist = Array(repeating: Array(repeating: 0, count: n), count: m)
        var reach = Array(repeating: Array(repeating: 0, count: n), count: m)
        var buildings = 0
        let dirs = [(1, 0), (-1, 0), (0, 1), (0, -1)]
        for i in 0..<m {
            for j in 0..<n where grid[i][j] == 1 {
                buildings += 1
                var visited = Array(repeating: Array(repeating: false, count: n), count: m)
                var queue = [(i, j)]
                var head = 0
                visited[i][j] = true
                var d = 0
                while head < queue.count {
                    d += 1
                    let end = queue.count
                    while head < end {
                        let (x, y) = queue[head]
                        head += 1
                        for (dx, dy) in dirs {
                            let nx = x + dx
                            let ny = y + dy
                            if nx >= 0, nx < m, ny >= 0, ny < n, !visited[nx][ny], grid[nx][ny] == 0 {
                                visited[nx][ny] = true
                                dist[nx][ny] += d
                                reach[nx][ny] += 1
                                queue.append((nx, ny))
                            }
                        }
                    }
                }
            }
        }
        var best = Int.max
        for i in 0..<m {
            for j in 0..<n where grid[i][j] == 0 && reach[i][j] == buildings {
                best = min(best, dist[i][j])
            }
        }
        return best == Int.max ? -1 : best
    }
}
