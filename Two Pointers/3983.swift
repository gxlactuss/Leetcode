class Solution {
    func canMakeSubsequence(_ s: String, _ t: String) -> Bool {
        let s = Array(s.utf8)
        let t = Array(t.utf8)
        let n = s.count
        let m = t.count
        var prefix = [Int](repeating: m + 1, count: n + 1)
        prefix[0] = 0
        var j = 0
        for i in 0..<n {
            while j < m && t[j] != s[i] {
                j += 1
            }
            if j == m {
                break
            }
            j += 1
            prefix[i + 1] = j
        }
        if prefix[n] <= m {
            return true
        }
        var suffix = [Int](repeating: -1, count: n + 1)
        suffix[n] = m
        j = m - 1
        for i in stride(from: n - 1, through: 0, by: -1) {
            while j >= 0 && t[j] != s[i] {
                j -= 1
            }
            if j < 0 {
                break
            }
            suffix[i] = j
            j -= 1
        }
        for i in 0..<n {
            if prefix[i] <= m && suffix[i + 1] >= 0 && prefix[i] < suffix[i + 1] {
                return true
            }
        }
        return false
    }
}
