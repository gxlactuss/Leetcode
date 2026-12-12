class Solution {
    func sumNumbers(_ root: TreeNode?) -> Int {
        func dfs(_ node: TreeNode?, _ cur: Int) -> Int {
            guard let node = node else { return 0 }
            let value = cur * 10 + node.val
            if node.left == nil && node.right == nil { return value }
            return dfs(node.left, value) + dfs(node.right, value)
        }
        return dfs(root, 0)
    }
}
