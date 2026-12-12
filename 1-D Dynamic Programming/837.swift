class Solution {
    func new21Game(_ n: Int, _ k: Int, _ maxPts: Int) -> Double {
        if k == 0 || n >= k + maxPts - 1 { return 1.0 }
        var dp = [Double](repeating: 0, count: n + 1)
        dp[0] = 1.0
        var window = 1.0
        var result = 0.0
        let w = Double(maxPts)
        for i in 1...n {
            dp[i] = window / w
            if i < k {
                window += dp[i]
            } else {
                result += dp[i]
            }
            if i - maxPts >= 0 && i - maxPts < k {
                window -= dp[i - maxPts]
            }
        }
        return result
    }
}
