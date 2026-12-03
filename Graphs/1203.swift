class Solution {
    func sortItems(_ n: Int, _ m: Int, _ group: [Int], _ beforeItems: [[Int]]) -> [Int] {
        var group = group
        var groupCount = m
        for i in 0..<n where group[i] == -1 {
            group[i] = groupCount
            groupCount += 1
        }
        var itemGraph = [[Int]](repeating: [], count: n)
        var itemIn = [Int](repeating: 0, count: n)
        var groupGraph = [[Int]](repeating: [], count: groupCount)
        var groupIn = [Int](repeating: 0, count: groupCount)
        for i in 0..<n {
            for b in beforeItems[i] {
                itemGraph[b].append(i)
                itemIn[i] += 1
                if group[b] != group[i] {
                    groupGraph[group[b]].append(group[i])
                    groupIn[group[i]] += 1
                }
            }
        }
        func topo(_ graph: [[Int]], _ indeg: [Int]) -> [Int] {
            var indeg = indeg
            var queue = [Int]()
            for i in 0..<graph.count where indeg[i] == 0 {
                queue.append(i)
            }
            var head = 0
            while head < queue.count {
                let u = queue[head]
                head += 1
                for v in graph[u] {
                    indeg[v] -= 1
                    if indeg[v] == 0 {
                        queue.append(v)
                    }
                }
            }
            return queue.count == graph.count ? queue : []
        }
        let itemOrder = topo(itemGraph, itemIn)
        let groupOrder = topo(groupGraph, groupIn)
        if itemOrder.isEmpty || groupOrder.isEmpty {
            return []
        }
        var members = [[Int]](repeating: [], count: groupCount)
        for item in itemOrder {
            members[group[item]].append(item)
        }
        var res = [Int]()
        for g in groupOrder {
            res += members[g]
        }
        return res
    }
}
