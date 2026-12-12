class Solution {
    func maxProductDifference(_ nums: [Int]) -> Int {
        let s = nums.sorted()
        let n = s.count
        return s[n - 1] * s[n - 2] - s[0] * s[1]
    }
}
