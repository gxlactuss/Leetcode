class Solution {
    func minimumAverageDifference(_ nums: [Int]) -> Int {
        let n = nums.count
        let total = nums.reduce(0, +)
        var prefix = 0
        var best = Int.max
        var answer = 0
        for i in 0..<n {
            prefix += nums[i]
            let left = prefix / (i + 1)
            let right = i == n - 1 ? 0 : (total - prefix) / (n - i - 1)
            let diff = abs(left - right)
            if diff < best {
                best = diff
                answer = i
            }
        }
        return answer
    }
}
