class Solution {
    func minCostII(_ costs: [[Int]]) -> Int {
        let k = costs[0].count
        var prev = [Int](repeating: 0, count: k)
        for row in costs {
            var min1 = Int.max
            var min2 = Int.max
            var idx = -1
            for (c, v) in prev.enumerated() {
                if v < min1 {
                    min2 = min1
                    min1 = v
                    idx = c
                } else if v < min2 {
                    min2 = v
                }
            }
            var cur = [Int](repeating: 0, count: k)
            for c in 0..<k {
                cur[c] = row[c] + (c == idx ? min2 : min1)
            }
            prev = cur
        }
        return prev.min()!
    }
}
