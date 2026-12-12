class Solution {
    func diameter(_ root: Node?) -> Int {
        var best = 0
        func depth(_ node: Node?) -> Int {
            guard let node = node else { return 0 }
            var first = 0
            var second = 0
            for child in node.children {
                let d = depth(child)
                if d > first {
                    second = first
                    first = d
                } else if d > second {
                    second = d
                }
            }
            best = max(best, first + second)
            return first + 1
        }
        _ = depth(root)
        return best
    }
}
