class Solution {
    func twoSumBSTs(_ root1: TreeNode?, _ root2: TreeNode?, _ target: Int) -> Bool {
        var values = Set<Int>()
        var stack = [TreeNode]()
        if let root1 = root1 { stack.append(root1) }
        while let node = stack.popLast() {
            values.insert(node.val)
            if let left = node.left { stack.append(left) }
            if let right = node.right { stack.append(right) }
        }
        if let root2 = root2 { stack.append(root2) }
        while let node = stack.popLast() {
            if values.contains(target - node.val) {
                return true
            }
            if let left = node.left { stack.append(left) }
            if let right = node.right { stack.append(right) }
        }
        return false
    }
}
