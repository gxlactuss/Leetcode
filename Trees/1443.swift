class Solution {
    func minTime(_ n: Int, _ edges: [[Int]], _ hasApple: [Bool]) -> Int {
        var adj = Array(repeating: [Int](), count: n)
        for e in edges {
            adj[e[0]].append(e[1])
            adj[e[1]].append(e[0])
        }
        var parent = Array(repeating: -1, count: n)
        var order = [0]
        var i = 0
        while i < order.count {
            let u = order[i]
            i += 1
            for v in adj[u] where v != parent[u] {
                parent[v] = u
                order.append(v)
            }
        }
        var need = hasApple
        var total = 0
        for u in order.reversed() where u != 0 {
            if need[u] {
                total += 2
                need[parent[u]] = true
            }
        }
        return total
    }
}
