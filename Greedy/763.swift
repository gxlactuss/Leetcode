class Solution {
    func partitionLabels(_ s: String) -> [Int] {
        let chars = Array(s.utf8)
        var last = [Int](repeating: 0, count: 128)
        for (i, ch) in chars.enumerated() { last[Int(ch)] = i }
        var result = [Int]()
        var start = 0
        var end = 0
        for (i, ch) in chars.enumerated() {
            end = max(end, last[Int(ch)])
            if i == end {
                result.append(end - start + 1)
                start = i + 1
            }
        }
        return result
    }
}
