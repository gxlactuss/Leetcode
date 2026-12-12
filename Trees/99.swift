class Solution {
    func recoverTree(_ root: TreeNode?) {
        var first: TreeNode? = nil
        var second: TreeNode? = nil
        var prev: TreeNode? = nil
        func inorder(_ node: TreeNode?) {
            guard let node = node else { return }
            inorder(node.left)
            if let p = prev, p.val > node.val {
                if first == nil { first = p }
                second = node
            }
            prev = node
            inorder(node.right)
        }
        inorder(root)
        if let a = first, let b = second {
            let t = a.val
            a.val = b.val
            b.val = t
        }
    }
}
