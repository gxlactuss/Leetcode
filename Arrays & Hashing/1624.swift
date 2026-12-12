class Solution {
    func maxLengthBetweenEqualCharacters(_ s: String) -> Int {
        var first = [Character: Int]()
        var best = -1
        for (i, c) in s.enumerated() {
            if let f = first[c] {
                best = max(best, i - f - 1)
            } else {
                first[c] = i
            }
        }
        return best
    }
}
