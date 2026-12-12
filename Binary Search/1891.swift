class Solution {
    func maxLength(_ ribbons: [Int], _ k: Int) -> Int {
        var l = 0
        var r = ribbons.max() ?? 0
        while l < r {
            let mid = (l + r + 1) / 2
            var pieces = 0
            for ribbon in ribbons { pieces += ribbon / mid }
            if pieces >= k {
                l = mid
            } else {
                r = mid - 1
            }
        }
        return l
    }
}
