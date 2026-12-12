class Solution {
    func closestKValues(_ root: TreeNode?, _ target: Double, _ k: Int) -> [Int] {
        var values = [Int]()
        var stack = [TreeNode]()
        var node = root
        while node != nil || !stack.isEmpty {
            while let cur = node {
                stack.append(cur)
                node = cur.left
            }
            let cur = stack.removeLast()
            values.append(cur.val)
            node = cur.right
        }
        var l = 0
        var r = values.count - 1
        while r - l + 1 > k {
            if abs(Double(values[l]) - target) > abs(Double(values[r]) - target) {
                l += 1
            } else {
                r -= 1
            }
        }
        return Array(values[l...r])
    }
}
