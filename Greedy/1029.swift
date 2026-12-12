class Solution {
    func twoCitySchedCost(_ costs: [[Int]]) -> Int {
        let sorted = costs.sorted { ($0[0] - $0[1]) < ($1[0] - $1[1]) }
        let half = sorted.count / 2
        var total = 0
        for i in 0..<sorted.count {
            total += i < half ? sorted[i][0] : sorted[i][1]
        }
        return total
    }
}
