class Solution {
    func minTransfers(_ transactions: [[Int]]) -> Int {
        var balance = [Int: Int]()
        for t in transactions {
            balance[t[0], default: 0] -= t[2]
            balance[t[1], default: 0] += t[2]
        }
        let debts = balance.values.filter { $0 != 0 }
        let n = debts.count
        if n == 0 { return 0 }
        var sums = [Int](repeating: 0, count: 1 << n)
        for mask in 1..<(1 << n) {
            let low = mask.trailingZeroBitCount
            sums[mask] = sums[mask & (mask - 1)] + debts[low]
        }
        var dp = [Int](repeating: 0, count: 1 << n)
        for mask in 1..<(1 << n) {
            var best = 0
            var sub = mask & (mask - 1)
            while sub > 0 {
                best = max(best, dp[sub] + dp[mask ^ sub])
                sub = (sub - 1) & mask
            }
            dp[mask] = best + (sums[mask] == 0 ? 1 : 0)
        }
        return n - dp[(1 << n) - 1]
    }
}
