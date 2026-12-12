class Solution {
    func maxPoints(_ points: [[Int]]) -> Int {
        let n = points[0].count
        var prev = points[0]
        for r in 1..<points.count {
            var left = [Int](repeating: 0, count: n)
            var right = [Int](repeating: 0, count: n)
            left[0] = prev[0]
            for j in 1..<n {
                left[j] = max(left[j - 1] - 1, prev[j])
            }
            right[n - 1] = prev[n - 1]
            var j = n - 2
            while j >= 0 {
                right[j] = max(right[j + 1] - 1, prev[j])
                j -= 1
            }
            var cur = [Int](repeating: 0, count: n)
            for c in 0..<n {
                cur[c] = points[r][c] + max(left[c], right[c])
            }
            prev = cur
        }
        return prev.max()!
    }
}
