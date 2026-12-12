class Solution {
    func minOperations(_ s: String) -> Int {
        var diff = 0
        for (i, c) in s.enumerated() {
            let expected: Character = i % 2 == 0 ? "0" : "1"
            if c != expected { diff += 1 }
        }
        return min(diff, s.count - diff)
    }
}
