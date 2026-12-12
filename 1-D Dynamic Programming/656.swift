class Solution {
    func cheapestJump(_ coins: [Int], _ maxJump: Int) -> [Int] {
        let n = coins.count
        if coins[n - 1] == -1 { return [] }
        let inf = Int.max / 2
        var dp = [Int](repeating: inf, count: n)
        var next = [Int](repeating: -1, count: n)
        dp[n - 1] = coins[n - 1]
        var i = n - 2
        while i >= 0 {
            if coins[i] != -1 {
                var j = i + 1
                while j <= min(n - 1, i + maxJump) {
                    if dp[j] < inf && dp[j] + coins[i] < dp[i] {
                        dp[i] = dp[j] + coins[i]
                        next[i] = j
                    }
                    j += 1
                }
            }
            i -= 1
        }
        if dp[0] >= inf { return [] }
        var path = [Int]()
        var cur = 0
        while cur != -1 {
            path.append(cur + 1)
            cur = next[cur]
        }
        return path
    }
}
