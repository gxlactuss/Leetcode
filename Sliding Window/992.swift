class Solution {
    func subarraysWithKDistinct(_ nums: [Int], _ k: Int) -> Int {
        func atMost(_ k: Int) -> Int {
            var count = [Int: Int]()
            var left = 0
            var result = 0
            for right in 0..<nums.count {
                count[nums[right], default: 0] += 1
                while count.count > k {
                    count[nums[left]]! -= 1
                    if count[nums[left]]! == 0 { count[nums[left]] = nil }
                    left += 1
                }
                result += right - left + 1
            }
            return result
        }
        return atMost(k) - atMost(k - 1)
    }
}
