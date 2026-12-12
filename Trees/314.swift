class Solution {
    func verticalOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root = root else { return [] }
        var columns = [Int: [Int]]()
        var queue: [(TreeNode, Int)] = [(root, 0)]
        var head = 0
        var lo = 0
        var hi = 0
        while head < queue.count {
            let (node, col) = queue[head]
            head += 1
            columns[col, default: []].append(node.val)
            lo = min(lo, col)
            hi = max(hi, col)
            if let left = node.left { queue.append((left, col - 1)) }
            if let right = node.right { queue.append((right, col + 1)) }
        }
        return (lo...hi).map { columns[$0]! }
    }
}
