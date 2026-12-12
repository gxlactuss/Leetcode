class Solution {
    func findDuplicateSubtrees(_ root: TreeNode?) -> [TreeNode?] {
        var ids = [[Int]: Int]()
        var counts = [Int: Int]()
        var result = [TreeNode?]()
        func visit(_ node: TreeNode?) -> Int {
            guard let node = node else { return 0 }
            let key = [node.val, visit(node.left), visit(node.right)]
            let id: Int
            if let existing = ids[key] {
                id = existing
            } else {
                id = ids.count + 1
                ids[key] = id
            }
            counts[id, default: 0] += 1
            if counts[id] == 2 { result.append(node) }
            return id
        }
        _ = visit(root)
        return result
    }
}
