class Solution {
    func leadsToDestination(_ n: Int, _ edges: [[Int]], _ source: Int, _ destination: Int) -> Bool {
        var graph = [[Int]](repeating: [], count: n)
        for edge in edges {
            graph[edge[0]].append(edge[1])
        }
        if !graph[destination].isEmpty {
            return false
        }
        var state = [Int](repeating: 0, count: n)
        func dfs(_ node: Int) -> Bool {
            if state[node] == 1 { return false }
            if state[node] == 2 { return true }
            if graph[node].isEmpty { return node == destination }
            state[node] = 1
            for next in graph[node] {
                if !dfs(next) { return false }
            }
            state[node] = 2
            return true
        }
        return dfs(source)
    }
}
