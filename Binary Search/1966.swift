class Solution {
    func binarySearchableNumbers(_ nums: [Int]) -> Int {
        let n = nums.count
        var maxLeft = [Int](repeating: Int.min, count: n)
        var current = Int.min
        for i in 0..<n {
            maxLeft[i] = current
            current = max(current, nums[i])
        }
        var count = 0
        var minRight = Int.max
        var i = n - 1
        while i >= 0 {
            if maxLeft[i] < nums[i] && nums[i] < minRight {
                count += 1
            }
            minRight = min(minRight, nums[i])
            i -= 1
        }
        return count
    }
}
