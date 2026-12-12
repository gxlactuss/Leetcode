class Solution {
    func zigzagLevelOrder(_ root: TreeNode?) -> [[Int]] {
        guard let root = root else { return [] }
        var result = [[Int]]()
        var level = [root]
        var leftToRight = true
        while !level.isEmpty {
            var values = level.map { $0.val }
            if !leftToRight { values.reverse() }
            result.append(values)
            leftToRight.toggle()
            var next = [TreeNode]()
            for node in level {
                if let left = node.left { next.append(left) }
                if let right = node.right { next.append(right) }
            }
            level = next
        }
        return result
    }
}
