class Solution {
    func hasAllCodes(_ s: String, _ k: Int) -> Bool {
        let chars = Array(s.utf8)
        let total = 1 << k
        if chars.count < k + total - 1 { return false }
        var seen = [Bool](repeating: false, count: total)
        var count = 0
        var hash = 0
        let mask = total - 1
        for i in 0..<chars.count {
            hash = ((hash << 1) & mask) | Int(chars[i] - 48)
            if i >= k - 1 && !seen[hash] {
                seen[hash] = true
                count += 1
                if count == total { return true }
            }
        }
        return false
    }
}
