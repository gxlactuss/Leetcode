class Solution {
    func minimumCost(_ nums: [Int], _ cost: [Int], _ k: Int) -> Int {
        let n = nums.count
        var prefNums = [Int](repeating: 0, count: n + 1)
        var prefCost = [Int](repeating: 0, count: n + 1)
        for i in 0..<n {
            prefNums[i + 1] = prefNums[i] + nums[i]
            prefCost[i + 1] = prefCost[i] + cost[i]
        }
        var dp = [Int](repeating: Int.max, count: n + 1)
        dp[0] = 0
        for i in 1...n {
            for j in 0..<i {
                let value = dp[j] + prefNums[i] * (prefCost[i] - prefCost[j]) + k * (prefCost[n] - prefCost[j])
                dp[i] = min(dp[i], value)
            }
        }
        return dp[n]
    }
}
