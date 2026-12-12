class Solution {
    func closestValue(_ root: TreeNode?, _ target: Double) -> Int {
        var best = root!.val
        var current = root
        while let node = current {
            let diff = abs(Double(node.val) - target)
            let bestDiff = abs(Double(best) - target)
            if diff < bestDiff || (diff == bestDiff && node.val < best) {
                best = node.val
            }
            current = target < Double(node.val) ? node.left : node.right
        }
        return best
    }
}
