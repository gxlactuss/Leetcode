class Solution {
    func inorderSuccessor(_ node: Node?) -> Node? {
        guard let node = node else { return nil }
        if var cur = node.right {
            while let l = cur.left { cur = l }
            return cur
        }
        var child = node
        var parent = node.parent
        while let p = parent, p.right === child {
            child = p
            parent = p.parent
        }
        return parent
    }
}
