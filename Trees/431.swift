class Codec {
    func encode(_ root: Node?) -> TreeNode? {
        guard let root = root else { return nil }
        let node = TreeNode(root.val)
        var cur: TreeNode? = nil
        for (i, child) in root.children.enumerated() {
            let enc = encode(child)
            if i == 0 {
                node.left = enc
            } else {
                cur?.right = enc
            }
            cur = enc
        }
        return node
    }

    func decode(_ root: TreeNode?) -> Node? {
        guard let root = root else { return nil }
        let node = Node(root.val)
        var cur = root.left
        while let c = cur {
            if let child = decode(c) {
                node.children.append(child)
            }
            cur = c.right
        }
        return node
    }
}
