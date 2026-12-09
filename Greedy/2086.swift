class Solution {
    func minimumBuckets(_ hamsters: String) -> Int {
        let s = Array(hamsters)
        let n = s.count
        var buckets = 0
        var i = 0
        while i < n {
            if s[i] == "H" {
                if i + 1 < n && s[i + 1] == "." {
                    buckets += 1
                    i += 3
                    continue
                } else if i > 0 && s[i - 1] == "." {
                    buckets += 1
                } else {
                    return -1
                }
            }
            i += 1
        }
        return buckets
    }
}
