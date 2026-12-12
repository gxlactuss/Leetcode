class Solution {
    func maxDepth(_ s: String) -> Int {
        var depth = 0
        var best = 0
        for c in s {
            if c == "(" {
                depth += 1
                best = max(best, depth)
            } else if c == ")" {
                depth -= 1
            }
        }
        return best
    }
}
