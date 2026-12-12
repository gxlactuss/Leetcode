class Solution {
    func rearrangeArray(_ nums: [Int]) -> [Int] {
        var result = Array(repeating: 0, count: nums.count)
        var pos = 0
        var neg = 1
        for x in nums {
            if x > 0 {
                result[pos] = x
                pos += 2
            } else {
                result[neg] = x
                neg += 2
            }
        }
        return result
    }
}
