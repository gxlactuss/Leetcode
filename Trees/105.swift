class Solution {
    func buildTree(_ preorder: [Int], _ inorder: [Int]) -> TreeNode? {
        var index = [Int: Int]()
        for (i, v) in inorder.enumerated() {
            index[v] = i
        }
        var pre = 0
        func build(_ lo: Int, _ hi: Int) -> TreeNode? {
            if lo > hi { return nil }
            let node = TreeNode(preorder[pre])
            pre += 1
            let mid = index[node.val]!
            node.left = build(lo, mid - 1)
            node.right = build(mid + 1, hi)
            return node
        }
        return build(0, inorder.count - 1)
    }
}
