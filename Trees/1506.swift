class Solution {
    func findRoot(_ tree: [Node]) -> Node? {
        var total = 0
        for node in tree {
            total += node.val
            for child in node.children {
                total -= child.val
            }
        }
        return tree.first { $0.val == total }
    }
}
