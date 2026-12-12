class BSTIterator {
    private var stack = [TreeNode]()

    init(_ root: TreeNode?) {
        pushLeft(root)
    }

    func next() -> Int {
        let node = stack.removeLast()
        pushLeft(node.right)
        return node.val
    }

    func hasNext() -> Bool {
        !stack.isEmpty
    }

    private func pushLeft(_ node: TreeNode?) {
        var current = node
        while let n = current {
            stack.append(n)
            current = n.left
        }
    }
}
