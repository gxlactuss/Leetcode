class Solution {
    func maxEnvelopes(_ envelopes: [[Int]]) -> Int {
        let sorted = envelopes.sorted { $0[0] == $1[0] ? $0[1] > $1[1] : $0[0] < $1[0] }
        var tails = [Int]()
        for e in sorted {
            let h = e[1]
            var lo = 0
            var hi = tails.count
            while lo < hi {
                let mid = (lo + hi) / 2
                if tails[mid] < h {
                    lo = mid + 1
                } else {
                    hi = mid
                }
            }
            if lo == tails.count {
                tails.append(h)
            } else {
                tails[lo] = h
            }
        }
        return tails.count
    }
}
