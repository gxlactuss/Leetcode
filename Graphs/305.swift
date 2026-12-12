class Solution {
    func numIslands2(_ m: Int, _ n: Int, _ positions: [[Int]]) -> [Int] {
        var parent = [Int](repeating: -1, count: m * n)
        var count = 0
        var result = [Int]()

        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }

        for p in positions {
            let id = p[0] * n + p[1]
            if parent[id] != -1 {
                result.append(count)
                continue
            }
            parent[id] = id
            count += 1
            for (dr, dc) in [(1, 0), (-1, 0), (0, 1), (0, -1)] {
                let r = p[0] + dr
                let c = p[1] + dc
                if r >= 0 && r < m && c >= 0 && c < n && parent[r * n + c] != -1 {
                    let a = find(id)
                    let b = find(r * n + c)
                    if a != b {
                        parent[a] = b
                        count -= 1
                    }
                }
            }
            result.append(count)
        }
        return result
    }
}
