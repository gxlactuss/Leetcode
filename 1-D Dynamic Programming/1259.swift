class Solution {
    func numberOfWays(_ numPeople: Int) -> Int {
        let mod = 1_000_000_007
        let m = numPeople / 2
        var dp = [Int](repeating: 0, count: m + 1)
        dp[0] = 1
        if m >= 1 {
            for i in 1...m {
                for j in 0..<i {
                    dp[i] = (dp[i] + dp[j] * dp[i - 1 - j]) % mod
                }
            }
        }
        return dp[m]
    }
}
