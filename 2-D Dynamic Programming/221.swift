class Solution {
    func maximalSquare(_ matrix: [[Character]]) -> Int {
        let rows = matrix.count
        let cols = matrix[0].count
        var dp = [Int](repeating: 0, count: cols + 1)
        var best = 0
        for i in 0..<rows {
            var diagonal = 0
            for j in 1...cols {
                let temp = dp[j]
                if matrix[i][j - 1] == "1" {
                    dp[j] = min(dp[j], dp[j - 1], diagonal) + 1
                    best = max(best, dp[j])
                } else {
                    dp[j] = 0
                }
                diagonal = temp
            }
        }
        return best * best
    }
}
