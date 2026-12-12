class Solution {
    func treeDiameter(_ edges: [[Int]]) -> Int {
        let n = edges.count + 1
        var graph = [[Int]](repeating: [], count: n)
        for e in edges {
            graph[e[0]].append(e[1])
            graph[e[1]].append(e[0])
        }

        func bfs(_ start: Int) -> (Int, Int) {
            var dist = [Int](repeating: -1, count: n)
            dist[start] = 0
            var queue = [start]
            var idx = 0
            var last = start
            while idx < queue.count {
                let u = queue[idx]
                idx += 1
                last = u
                for v in graph[u] where dist[v] == -1 {
                    dist[v] = dist[u] + 1
                    queue.append(v)
                }
            }
            return (last, dist[last])
        }

        let (far, _) = bfs(0)
        return bfs(far).1
    }
}
