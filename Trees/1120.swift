class Solution {
    func maximumAverageSubtree(_ root: TreeNode?) -> Double {
        var best = 0.0
        func dfs(_ node: TreeNode?) -> (sum: Int, count: Int) {
            guard let node = node else { return (0, 0) }
            let left = dfs(node.left)
            let right = dfs(node.right)
            let sum = left.sum + right.sum + node.val
            let count = left.count + right.count + 1
            best = max(best, Double(sum) / Double(count))
            return (sum, count)
        }
        _ = dfs(root)
        return best
    }
}
