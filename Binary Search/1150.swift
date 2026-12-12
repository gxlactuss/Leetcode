class Solution {
    func isMajorityElement(_ nums: [Int], _ target: Int) -> Bool {
        func lowerBound(_ x: Int) -> Int {
            var l = 0
            var r = nums.count
            while l < r {
                let mid = (l + r) / 2
                if nums[mid] < x {
                    l = mid + 1
                } else {
                    r = mid
                }
            }
            return l
        }
        let first = lowerBound(target)
        let last = lowerBound(target + 1)
        return last - first > nums.count / 2
    }
}
