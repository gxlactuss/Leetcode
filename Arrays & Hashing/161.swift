class Solution {
    func isOneEditDistance(_ s: String, _ t: String) -> Bool {
        let a = Array(s), b = Array(t)
        if abs(a.count - b.count) > 1 { return false }
        if a.count > b.count { return isOneEditDistance(t, s) }
        for i in 0..<a.count {
            if a[i] != b[i] {
                if a.count == b.count {
                    return a[(i + 1)...] == b[(i + 1)...]
                }
                return a[i...] == b[(i + 1)...]
            }
        }
        return b.count == a.count + 1
    }
}
