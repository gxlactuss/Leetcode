class Solution {
    func numKLenSubstrNoRepeats(_ s: String, _ k: Int) -> Int {
        let chars = Array(s.utf8)
        if k > chars.count { return 0 }
        var lastSeen = [Int](repeating: -1, count: 128)
        var left = 0
        var result = 0
        for right in 0..<chars.count {
            let c = Int(chars[right])
            left = max(left, lastSeen[c] + 1)
            lastSeen[c] = right
            if right - left + 1 >= k { result += 1 }
        }
        return result
    }
}
