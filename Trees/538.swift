class Solution {
    func convertBST(_ root: TreeNode?) -> TreeNode? {
        var sum = 0
        func visit(_ node: TreeNode?) {
            guard let node = node else { return }
            visit(node.right)
            sum += node.val
            node.val = sum
            visit(node.left)
        }
        visit(root)
        return root
    }
}
