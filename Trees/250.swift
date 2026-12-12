class Solution {
    func countUnivalSubtrees(_ root: TreeNode?) -> Int {
        var count = 0
        func isUnival(_ node: TreeNode?) -> Bool {
            guard let node = node else { return true }
            let left = isUnival(node.left)
            let right = isUnival(node.right)
            if !left || !right { return false }
            if let l = node.left, l.val != node.val { return false }
            if let r = node.right, r.val != node.val { return false }
            count += 1
            return true
        }
        _ = isUnival(root)
        return count
    }
}
