class Solution {
    func findMissingRanges(_ nums: [Int], _ lower: Int, _ upper: Int) -> [[Int]] {
        var result = [[Int]]()
        var prev = lower - 1
        for num in nums + [upper + 1] {
            if num - prev > 1 {
                result.append([prev + 1, num - 1])
            }
            prev = num
        }
        return result
    }
}
