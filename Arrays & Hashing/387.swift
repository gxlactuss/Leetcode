class Solution {
    func firstUniqChar(_ s: String) -> Int {
        let chars = Array(s.utf8)
        var count = [Int](repeating: 0, count: 256)
        for c in chars { count[Int(c)] += 1 }
        for (i, c) in chars.enumerated() where count[Int(c)] == 1 {
            return i
        }
        return -1
    }
}
