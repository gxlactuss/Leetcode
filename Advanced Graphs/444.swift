class Solution {
    func sequenceReconstruction(_ nums: [Int], _ sequences: [[Int]]) -> Bool {
        let n = nums.count
        var graph = [[Int]](repeating: [], count: n + 1)
        var indegree = [Int](repeating: 0, count: n + 1)
        for seq in sequences {
            if seq.count < 2 { continue }
            for i in 0..<(seq.count - 1) {
                graph[seq[i]].append(seq[i + 1])
                indegree[seq[i + 1]] += 1
            }
        }
        var queue = [Int]()
        for v in 1...n where indegree[v] == 0 { queue.append(v) }
        var idx = 0
        var order = [Int]()
        while idx < queue.count {
            if queue.count - idx > 1 { return false }
            let u = queue[idx]
            idx += 1
            order.append(u)
            for v in graph[u] {
                indegree[v] -= 1
                if indegree[v] == 0 { queue.append(v) }
            }
        }
        return order == nums
    }
}
