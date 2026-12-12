class Solution {
    func largestBSTSubtree(_ root: TreeNode?) -> Int {
        var best = 0
        func dfs(_ node: TreeNode?) -> (Int, Int, Int, Bool) {
            guard let node = node else { return (Int.max, Int.min, 0, true) }
            let l = dfs(node.left)
            let r = dfs(node.right)
            if l.3 && r.3 && l.1 < node.val && node.val < r.0 {
                let size = l.2 + r.2 + 1
                best = max(best, size)
                return (min(l.0, node.val), max(r.1, node.val), size, true)
            }
            return (0, 0, 0, false)
        }
        _ = dfs(root)
        return best
    }
}
