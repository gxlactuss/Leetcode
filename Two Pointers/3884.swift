class Solution {
    func firstMatchingIndex(_ s: String) -> Int {
        let chars = Array(s)
        let n = chars.count
        for i in 0..<n where chars[i] == chars[n - i - 1] {
            return i
        }
        return -1
    }
}
