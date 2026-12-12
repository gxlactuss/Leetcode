class Solution {
    func minmaxGasDist(_ stations: [Int], _ k: Int) -> Double {
        var lo = 0.0
        var hi = Double(stations[stations.count - 1] - stations[0])
        while hi - lo > 1e-7 {
            let mid = (lo + hi) / 2
            var needed = 0
            for i in 1..<stations.count {
                needed += Int(Double(stations[i] - stations[i - 1]) / mid)
            }
            if needed <= k {
                hi = mid
            } else {
                lo = mid
            }
        }
        return hi
    }
}
