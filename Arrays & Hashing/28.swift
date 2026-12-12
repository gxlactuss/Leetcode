class Solution {
    func strStr(_ haystack: String, _ needle: String) -> Int {
        let h = Array(haystack.utf8)
        let n = Array(needle.utf8)
        if n.isEmpty { return 0 }
        if n.count > h.count { return -1 }
        var lps = [Int](repeating: 0, count: n.count)
        var k = 0
        for i in 1..<n.count {
            while k > 0 && n[i] != n[k] { k = lps[k - 1] }
            if n[i] == n[k] { k += 1 }
            lps[i] = k
        }
        k = 0
        for i in 0..<h.count {
            while k > 0 && h[i] != n[k] { k = lps[k - 1] }
            if h[i] == n[k] { k += 1 }
            if k == n.count { return i - n.count + 1 }
        }
        return -1
    }
}
