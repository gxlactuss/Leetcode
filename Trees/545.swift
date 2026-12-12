class Solution {
    func boundaryOfBinaryTree(_ root: TreeNode?) -> [Int] {
        guard let root = root else { return [] }
        func isLeaf(_ node: TreeNode) -> Bool {
            return node.left == nil && node.right == nil
        }
        var result = [Int]()
        if !isLeaf(root) { result.append(root.val) }

        var node = root.left
        while let cur = node {
            if !isLeaf(cur) { result.append(cur.val) }
            node = cur.left ?? cur.right
        }

        var stack = [root]
        while let cur = stack.popLast() {
            if isLeaf(cur) { result.append(cur.val) }
            if let r = cur.right { stack.append(r) }
            if let l = cur.left { stack.append(l) }
        }

        var right = [Int]()
        node = root.right
        while let cur = node {
            if !isLeaf(cur) { right.append(cur.val) }
            node = cur.right ?? cur.left
        }
        result.append(contentsOf: right.reversed())
        return result
    }
}
