class Solution {
    func twoSumLessThanK(_ nums: [Int], _ k: Int) -> Int {
        let a = nums.sorted()
        var left = 0
        var right = a.count - 1
        var best = -1
        while left < right {
            let s = a[left] + a[right]
            if s < k {
                best = max(best, s)
                left += 1
            } else {
                right -= 1
            }
        }
        return best
    }
}
