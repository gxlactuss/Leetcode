class Solution {
    func getFinalState(_ nums: [Int], _ k: Int, _ multiplier: Int) -> [Int] {
        var nums = nums
        for _ in 0..<k {
            var idx = 0
            for i in 1..<nums.count where nums[i] < nums[idx] {
                idx = i
            }
            nums[idx] *= multiplier
        }
        return nums
    }
}
