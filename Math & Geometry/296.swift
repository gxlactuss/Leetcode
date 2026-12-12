class Solution {
    func minTotalDistance(_ grid: [[Int]]) -> Int {
        var rows = [Int](), cols = [Int]()
        for i in 0..<grid.count {
            for j in 0..<grid[0].count where grid[i][j] == 1 {
                rows.append(i)
            }
        }
        for j in 0..<grid[0].count {
            for i in 0..<grid.count where grid[i][j] == 1 {
                cols.append(j)
            }
        }
        func dist(_ a: [Int]) -> Int {
            var l = 0, r = a.count - 1, total = 0
            while l < r {
                total += a[r] - a[l]
                l += 1
                r -= 1
            }
            return total
        }
        return dist(rows) + dist(cols)
    }
}
