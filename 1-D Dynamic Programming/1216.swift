class Solution {
    func isValidPalindrome(_ s: String, _ k: Int) -> Bool {
        let chars = Array(s)
        let n = chars.count
        var dp = [Int](repeating: 0, count: n)
        for i in stride(from: n - 1, through: 0, by: -1) {
            var prevDiag = 0
            dp[i] = 1
            for j in (i + 1)..<max(n, i + 1) {
                let temp = dp[j]
                if chars[i] == chars[j] {
                    dp[j] = prevDiag + 2
                } else {
                    dp[j] = max(dp[j], dp[j - 1])
                }
                prevDiag = temp
            }
        }
        return n - dp[n - 1] <= k
    }
}
