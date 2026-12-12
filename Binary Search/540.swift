class Solution {
    func singleNonDuplicate(_ nums: [Int]) -> Int {
        var lo = 0
        var hi = nums.count - 1
        while lo < hi {
            var mid = (lo + hi) / 2
            if mid % 2 == 1 { mid -= 1 }
            if nums[mid] == nums[mid + 1] {
                lo = mid + 2
            } else {
                hi = mid
            }
        }
        return nums[lo]
    }
}
