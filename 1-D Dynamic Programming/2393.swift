class Solution {
    func countSubarrays(_ nums: [Int]) -> Int {
        var total = 0, run = 0
        for i in 0..<nums.count {
            if i > 0 && nums[i] > nums[i - 1] { run += 1 } else { run = 1 }
            total += run
        }
        return total
    }
}
