class Solution {
    func searchRange(_ nums: [Int], _ target: Int) -> [Int] {
        func lowerBound(_ value: Int) -> Int {
            var low = 0
            var high = nums.count
            while low < high {
                let mid = (low + high) / 2
                if nums[mid] < value {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            return low
        }
        let first = lowerBound(target)
        if first == nums.count || nums[first] != target {
            return [-1, -1]
        }
        return [first, lowerBound(target + 1) - 1]
    }
}
