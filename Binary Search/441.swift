class Solution {
    func arrangeCoins(_ n: Int) -> Int {
        var lo = 0, hi = n
        while lo < hi {
            let mid = (lo + hi + 1) / 2
            if mid * (mid + 1) / 2 <= n {
                lo = mid
            } else {
                hi = mid - 1
            }
        }
        return lo
    }
}
