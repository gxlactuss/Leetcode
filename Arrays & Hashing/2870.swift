class Solution {
    func minOperations(_ nums: [Int]) -> Int {
        var counts = [Int: Int]()
        for num in nums { counts[num, default: 0] += 1 }
        var result = 0
        for count in counts.values {
            if count == 1 { return -1 }
            result += (count + 2) / 3
        }
        return result
    }
}
