class Solution {
    func upsideDownBinaryTree(_ root: TreeNode?) -> TreeNode? {
        var cur = root
        var parent: TreeNode? = nil
        var sibling: TreeNode? = nil
        while let node = cur {
            let next = node.left
            node.left = sibling
            sibling = node.right
            node.right = parent
            parent = node
            cur = next
        }
        return parent
    }
}
