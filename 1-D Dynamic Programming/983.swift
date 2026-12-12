class Solution {
    func mincostTickets(_ days: [Int], _ costs: [Int]) -> Int {
        let last = days[days.count - 1]
        let travel = Set(days)
        var dp = [Int](repeating: 0, count: last + 1)
        if last >= 1 {
            for day in 1...last {
                if !travel.contains(day) {
                    dp[day] = dp[day - 1]
                } else {
                    dp[day] = min(
                        dp[day - 1] + costs[0],
                        dp[max(0, day - 7)] + costs[1],
                        dp[max(0, day - 30)] + costs[2]
                    )
                }
            }
        }
        return dp[last]
    }
}
