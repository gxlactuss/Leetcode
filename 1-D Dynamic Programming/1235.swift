class Solution {
    func jobScheduling(_ startTime: [Int], _ endTime: [Int], _ profit: [Int]) -> Int {
        let jobs = (0..<startTime.count).sorted { endTime[$0] < endTime[$1] }
        var ends = [0]
        var best = [0]
        for job in jobs {
            var low = 0
            var high = ends.count
            while low < high {
                let mid = (low + high) / 2
                if ends[mid] <= startTime[job] {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            let candidate = best[low - 1] + profit[job]
            if candidate > best[best.count - 1] {
                ends.append(endTime[job])
                best.append(candidate)
            }
        }
        return best[best.count - 1]
    }
}
