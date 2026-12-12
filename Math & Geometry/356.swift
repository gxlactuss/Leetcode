class Solution {
    func isReflected(_ points: [[Int]]) -> Bool {
        var minX = Int.max
        var maxX = Int.min
        var seen = Set<[Int]>()
        for p in points {
            minX = min(minX, p[0])
            maxX = max(maxX, p[0])
            seen.insert(p)
        }
        let sum = minX + maxX
        for p in points {
            if !seen.contains([sum - p[0], p[1]]) { return false }
        }
        return true
    }
}
