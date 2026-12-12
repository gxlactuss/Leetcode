class Solution {
    func longestSubarray(_ nums: [Int], _ limit: Int) -> Int {
        var maxQ = [Int]()
        var minQ = [Int]()
        var maxHead = 0
        var minHead = 0
        var left = 0
        var best = 0
        for right in 0..<nums.count {
            while maxQ.count > maxHead && nums[maxQ.last!] <= nums[right] { maxQ.removeLast() }
            maxQ.append(right)
            while minQ.count > minHead && nums[minQ.last!] >= nums[right] { minQ.removeLast() }
            minQ.append(right)
            while nums[maxQ[maxHead]] - nums[minQ[minHead]] > limit {
                left += 1
                if maxQ[maxHead] < left { maxHead += 1 }
                if minQ[minHead] < left { minHead += 1 }
            }
            best = max(best, right - left + 1)
        }
        return best
    }
}
