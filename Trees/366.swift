class Solution {
    func findLeaves(_ root: TreeNode?) -> [[Int]] {
        var result = [[Int]]()
        func height(_ node: TreeNode?) -> Int {
            guard let node = node else { return -1 }
            let level = max(height(node.left), height(node.right)) + 1
            if level == result.count {
                result.append([])
            }
            result[level].append(node.val)
            return level
        }
        _ = height(root)
        return result
    }
}
