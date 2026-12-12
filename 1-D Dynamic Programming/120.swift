class Solution {
    func minimumTotal(_ triangle: [[Int]]) -> Int {
        var dp = triangle[triangle.count - 1]
        for row in stride(from: triangle.count - 2, through: 0, by: -1) {
            for i in 0..<triangle[row].count {
                dp[i] = triangle[row][i] + min(dp[i], dp[i + 1])
            }
        }
        return dp[0]
    }
}
