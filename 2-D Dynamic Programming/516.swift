class Solution {
    func longestPalindromeSubseq(_ s: String) -> Int {
        let a = Array(s)
        let n = a.count
        var dp = Array(repeating: 0, count: n)
        for i in stride(from: n - 1, through: 0, by: -1) {
            dp[i] = 1
            var prev = 0
            for j in stride(from: i + 1, to: n, by: 1) {
                let temp = dp[j]
                if a[i] == a[j] {
                    dp[j] = prev + 2
                } else {
                    dp[j] = max(dp[j], dp[j - 1])
                }
                prev = temp
            }
        }
        return n == 0 ? 0 : dp[n - 1]
    }
}
