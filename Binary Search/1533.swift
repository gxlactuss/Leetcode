class Solution {
    func getIndex(_ reader: ArrayReader) -> Int {
        var lo = 0
        var hi = reader.length() - 1
        while lo < hi {
            let len = hi - lo + 1
            let half = len / 2
            if len % 2 == 1 {
                let r = reader.compareSub(lo, lo + half - 1, lo + half, lo + 2 * half - 1)
                if r == 0 { return hi }
                if r == 1 {
                    hi = lo + half - 1
                } else {
                    lo = lo + half
                    hi = lo + half - 1
                }
            } else {
                let r = reader.compareSub(lo, lo + half - 1, lo + half, hi)
                if r == 1 {
                    hi = lo + half - 1
                } else {
                    lo = lo + half
                }
            }
        }
        return lo
    }
}
