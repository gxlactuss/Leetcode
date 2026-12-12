class Solution {
    func maxA(_ n: Int) -> Int {
        var dp = [Int](repeating: 0, count: n + 1)
        if n >= 1 {
            for i in 1...n {
                dp[i] = dp[i - 1] + 1
                if i > 3 {
                    for j in 2..<(i - 1) {
                        dp[i] = max(dp[i], dp[j - 1] * (i - j))
                    }
                }
            }
        }
        return dp[n]
    }
}
