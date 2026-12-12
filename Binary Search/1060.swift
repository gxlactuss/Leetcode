class Solution {
    func missingElement(_ nums: [Int], _ k: Int) -> Int {
        func missing(_ i: Int) -> Int {
            nums[i] - nums[0] - i
        }
        let n = nums.count
        if k > missing(n - 1) { return nums[n - 1] + k - missing(n - 1) }
        var l = 0
        var r = n - 1
        while l < r {
            let mid = (l + r) / 2
            if missing(mid) < k {
                l = mid + 1
            } else {
                r = mid
            }
        }
        return nums[l - 1] + k - missing(l - 1)
    }
}
