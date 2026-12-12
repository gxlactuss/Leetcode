class Solution {
    func treeToDoublyList(_ root: Node?) -> Node? {
        guard let root = root else { return nil }
        var first: Node?
        var last: Node?
        func inorder(_ node: Node?) {
            guard let node = node else { return }
            inorder(node.left)
            if let l = last {
                l.right = node
                node.left = l
            } else {
                first = node
            }
            last = node
            inorder(node.right)
        }
        inorder(root)
        first!.left = last
        last!.right = first
        return first
    }
}
