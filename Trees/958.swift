class Solution {
    func isCompleteTree(_ root: TreeNode?) -> Bool {
        var queue: [TreeNode?] = [root]
        var idx = 0
        var seenNil = false
        while idx < queue.count {
            let node = queue[idx]
            idx += 1
            if let node = node {
                if seenNil { return false }
                queue.append(node.left)
                queue.append(node.right)
            } else {
                seenNil = true
            }
        }
        return true
    }
}
