class Solution {
    func cherryPickup(_ grid: [[Int]]) -> Int {
        let n = grid.count
        let neg = Int.min / 2
        var dp = [[Int]](repeating: [Int](repeating: neg, count: n), count: n)
        dp[0][0] = grid[0][0]
        if n == 1 { return grid[0][0] }
        for k in 1...(2 * n - 2) {
            var next = [[Int]](repeating: [Int](repeating: neg, count: n), count: n)
            let lo = max(0, k - n + 1)
            let hi = min(n - 1, k)
            for i in lo...hi {
                let j = k - i
                if grid[i][j] == -1 { continue }
                for p in lo...hi {
                    let q = k - p
                    if grid[p][q] == -1 { continue }
                    var best = neg
                    for a in [i - 1, i] where a >= 0 {
                        for b in [p - 1, p] where b >= 0 {
                            best = max(best, dp[a][b])
                        }
                    }
                    if best < 0 { continue }
                    var gain = grid[i][j]
                    if i != p { gain += grid[p][q] }
                    next[i][p] = best + gain
                }
            }
            dp = next
        }
        return max(0, dp[n - 1][n - 1])
    }
}
