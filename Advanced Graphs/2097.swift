class Solution {
    func validArrangement(_ pairs: [[Int]]) -> [[Int]] {
        var graph = [Int: [Int]]()
        var balance = [Int: Int]()
        for pair in pairs {
            graph[pair[0], default: []].append(pair[1])
            balance[pair[0], default: 0] += 1
            balance[pair[1], default: 0] -= 1
        }
        var start = pairs[0][0]
        for (node, diff) in balance where diff == 1 {
            start = node
        }
        var path = [Int]()
        var stack = [start]
        while let node = stack.last {
            if let next = graph[node]?.popLast() {
                stack.append(next)
            } else {
                path.append(stack.removeLast())
            }
        }
        path.reverse()
        var result = [[Int]]()
        for i in 1..<path.count {
            result.append([path[i - 1], path[i]])
        }
        return result
    }
}
