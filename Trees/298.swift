class Solution {
    func longestConsecutive(_ root: TreeNode?) -> Int {
        var best = 0
        func dfs(_ node: TreeNode?, _ parent: Int, _ length: Int) {
            guard let node = node else { return }
            let current = node.val == parent + 1 ? length + 1 : 1
            best = max(best, current)
            dfs(node.left, node.val, current)
            dfs(node.right, node.val, current)
        }
        if let root = root { dfs(root, root.val, 0) }
        return best
    }
}
