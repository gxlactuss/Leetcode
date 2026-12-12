class Solution {
    func buildTree(_ inorder: [Int], _ postorder: [Int]) -> TreeNode? {
        var index = [Int: Int]()
        for (i, v) in inorder.enumerated() { index[v] = i }
        var post = postorder.count - 1
        func build(_ lo: Int, _ hi: Int) -> TreeNode? {
            if lo > hi { return nil }
            let node = TreeNode(postorder[post])
            post -= 1
            let mid = index[node.val]!
            node.right = build(mid + 1, hi)
            node.left = build(lo, mid - 1)
            return node
        }
        return build(0, inorder.count - 1)
    }
}
