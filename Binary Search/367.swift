class Solution {
    func isPerfectSquare(_ num: Int) -> Bool {
        var l = 1
        var r = num
        while l <= r {
            let mid = (l + r) / 2
            let sq = mid * mid
            if sq == num { return true }
            if sq < num {
                l = mid + 1
            } else {
                r = mid - 1
            }
        }
        return false
    }
}
