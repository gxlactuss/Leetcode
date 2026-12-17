class Solution {
    func longestArithmetic(_ nums: [Int]) -> Int {
        let n = nums.count
        var left = [Int](repeating: 1, count: n)
        var right = [Int](repeating: 1, count: n)
        for i in 1..<n {
            left[i] = 2
            if i >= 2 && nums[i] - nums[i - 1] == nums[i - 1] - nums[i - 2] {
                left[i] = left[i - 1] + 1
            }
        }
        for i in stride(from: n - 2, through: 0, by: -1) {
            right[i] = 2
            if i + 2 < n && nums[i + 1] - nums[i] == nums[i + 2] - nums[i + 1] {
                right[i] = right[i + 1] + 1
            }
        }
        var best = 0
        for i in 0..<n {
            best = max(best, left[i])
            if i > 0 { best = max(best, left[i - 1] + 1) }
            if i + 1 < n { best = max(best, right[i + 1] + 1) }
            if i > 0 && i + 1 < n {
                let gap = nums[i + 1] - nums[i - 1]
                if gap % 2 != 0 { continue }
                let d = gap / 2
                if i >= 2 && nums[i - 1] - nums[i - 2] == d {
                    best = max(best, left[i - 1] + 1 + (i + 2 < n && nums[i + 2] - nums[i + 1] == d ? right[i + 1] : 1))
                } else if i + 2 < n && nums[i + 2] - nums[i + 1] == d {
                    best = max(best, right[i + 1] + 2)
                } else {
                    best = max(best, 3)
                }
            }
        }
        return best
    }
}
