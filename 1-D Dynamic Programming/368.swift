class Solution {
    func largestDivisibleSubset(_ nums: [Int]) -> [Int] {
        let a = nums.sorted()
        let n = a.count
        var dp = [Int](repeating: 1, count: n)
        var prev = [Int](repeating: -1, count: n)
        var best = 0
        for i in 0..<n {
            for j in 0..<i where a[i] % a[j] == 0 && dp[j] + 1 > dp[i] {
                dp[i] = dp[j] + 1
                prev[i] = j
            }
            if dp[i] > dp[best] { best = i }
        }
        var result = [Int]()
        var cur = best
        while cur != -1 {
            result.append(a[cur])
            cur = prev[cur]
        }
        return result
    }
}
