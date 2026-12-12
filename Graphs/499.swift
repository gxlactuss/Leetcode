class Solution {
    func findShortestWay(_ maze: [[Int]], _ ball: [Int], _ hole: [Int]) -> String {
        let rows = maze.count
        let cols = maze[0].count
        let dirs: [(Int, Int, Character)] = [(1, 0, "d"), (0, -1, "l"), (0, 1, "r"), (-1, 0, "u")]
        var dist = [[Int]](repeating: [Int](repeating: Int.max, count: cols), count: rows)
        var paths = [[String]](repeating: [String](repeating: "", count: cols), count: rows)
        dist[ball[0]][ball[1]] = 0
        var queue = [(ball[0], ball[1])]
        var head = 0
        while head < queue.count {
            let (r, c) = queue[head]
            head += 1
            for (dr, dc, ch) in dirs {
                var nr = r
                var nc = c
                var steps = 0
                while true {
                    let tr = nr + dr
                    let tc = nc + dc
                    if tr < 0 || tr >= rows || tc < 0 || tc >= cols || maze[tr][tc] == 1 {
                        break
                    }
                    nr = tr
                    nc = tc
                    steps += 1
                    if nr == hole[0] && nc == hole[1] {
                        break
                    }
                }
                if steps == 0 {
                    continue
                }
                let newDist = dist[r][c] + steps
                let newPath = paths[r][c] + String(ch)
                if newDist < dist[nr][nc] || (newDist == dist[nr][nc] && newPath < paths[nr][nc]) {
                    dist[nr][nc] = newDist
                    paths[nr][nc] = newPath
                    queue.append((nr, nc))
                }
            }
        }
        return dist[hole[0]][hole[1]] == Int.max ? "impossible" : paths[hole[0]][hole[1]]
    }
}
