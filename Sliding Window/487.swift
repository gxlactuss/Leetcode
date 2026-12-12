class Solution {
    func findMaxConsecutiveOnes(_ nums: [Int]) -> Int {
        var left = 0, zeros = 0, best = 0
        for right in 0..<nums.count {
            if nums[right] == 0 { zeros += 1 }
            while zeros > 1 {
                if nums[left] == 0 { zeros -= 1 }
                left += 1
            }
            best = max(best, right - left + 1)
        }
        return best
    }
}
