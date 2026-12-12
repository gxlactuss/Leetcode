class Solution {
    func minNumberOperations(_ target: [Int]) -> Int {
        var result = 0
        var prev = 0
        for x in target {
            if x > prev { result += x - prev }
            prev = x
        }
        return result
    }
}
