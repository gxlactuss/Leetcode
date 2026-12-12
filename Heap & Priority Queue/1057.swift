class Solution {
    func assignBikes(_ workers: [[Int]], _ bikes: [[Int]]) -> [Int] {
        var buckets = [[(Int, Int)]](repeating: [], count: 2001)
        for (i, w) in workers.enumerated() {
            for (j, b) in bikes.enumerated() {
                buckets[abs(w[0] - b[0]) + abs(w[1] - b[1])].append((i, j))
            }
        }
        var result = [Int](repeating: -1, count: workers.count)
        var used = [Bool](repeating: false, count: bikes.count)
        var assigned = 0
        for bucket in buckets {
            for (i, j) in bucket {
                if result[i] == -1 && !used[j] {
                    result[i] = j
                    used[j] = true
                    assigned += 1
                }
            }
            if assigned == workers.count { break }
        }
        return result
    }
}
