class Solution {
    func maxDistance(_ arrays: [[Int]]) -> Int {
        var lo = arrays[0].first!, hi = arrays[0].last!
        var best = 0
        for i in 1..<arrays.count {
            let a = arrays[i]
            best = max(best, abs(a.last! - lo), abs(hi - a.first!))
            lo = min(lo, a.first!)
            hi = max(hi, a.last!)
        }
        return best
    }
}
