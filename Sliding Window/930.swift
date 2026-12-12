class Solution {
    func numSubarraysWithSum(_ nums: [Int], _ goal: Int) -> Int {
        func atMost(_ limit: Int) -> Int {
            if limit < 0 { return 0 }
            var left = 0
            var sum = 0
            var count = 0
            for right in 0..<nums.count {
                sum += nums[right]
                while sum > limit {
                    sum -= nums[left]
                    left += 1
                }
                count += right - left + 1
            }
            return count
        }
        return atMost(goal) - atMost(goal - 1)
    }
}
