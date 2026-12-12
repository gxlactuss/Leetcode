class Solution {
    func findErrorNums(_ nums: [Int]) -> [Int] {
        var seen = Array(repeating: false, count: nums.count + 1)
        var dup = 0
        var sum = 0
        for x in nums {
            if seen[x] { dup = x } else { seen[x] = true; sum += x }
        }
        let n = nums.count
        return [dup, n * (n + 1) / 2 - sum]
    }
}
