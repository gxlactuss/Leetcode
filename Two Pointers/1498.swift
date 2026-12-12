class Solution {
    func numSubseq(_ nums: [Int], _ target: Int) -> Int {
        let mod = 1_000_000_007
        let nums = nums.sorted()
        var pow2 = [Int](repeating: 1, count: nums.count + 1)
        for i in 1...nums.count { pow2[i] = pow2[i - 1] * 2 % mod }
        var l = 0
        var r = nums.count - 1
        var result = 0
        while l <= r {
            if nums[l] + nums[r] <= target {
                result = (result + pow2[r - l]) % mod
                l += 1
            } else {
                r -= 1
            }
        }
        return result
    }
}
