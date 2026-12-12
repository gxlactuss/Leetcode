class Solution {
    private var best = 0

    func longestConsecutive(_ root: TreeNode?) -> Int {
        best = 0
        _ = dfs(root)
        return best
    }

    private func dfs(_ node: TreeNode?) -> (inc: Int, dec: Int) {
        guard let node = node else { return (0, 0) }
        var inc = 1
        var dec = 1
        for child in [node.left, node.right] {
            guard let child = child else { continue }
            let res = dfs(child)
            if child.val == node.val + 1 { inc = max(inc, res.inc + 1) }
            if child.val == node.val - 1 { dec = max(dec, res.dec + 1) }
        }
        best = max(best, inc + dec - 1)
        return (inc, dec)
    }
}
