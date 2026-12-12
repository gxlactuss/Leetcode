class Solution {
    func findMaxForm(_ strs: [String], _ m: Int, _ n: Int) -> Int {
        var dp = [[Int]](repeating: [Int](repeating: 0, count: n + 1), count: m + 1)
        for str in strs {
            var zeros = 0
            var ones = 0
            for c in str {
                if c == "0" { zeros += 1 } else { ones += 1 }
            }
            if zeros > m || ones > n { continue }
            for i in stride(from: m, through: zeros, by: -1) {
                for j in stride(from: n, through: ones, by: -1) {
                    dp[i][j] = max(dp[i][j], dp[i - zeros][j - ones] + 1)
                }
            }
        }
        return dp[m][n]
    }
}
