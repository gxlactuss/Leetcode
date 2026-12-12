class Solution {
    func cloneTree(_ root: Node?) -> NodeCopy? {
        guard let root = root else { return nil }
        let copy = NodeCopy(root.val)
        copy.children = root.children.compactMap { cloneTree($0) }
        return copy
    }
}
