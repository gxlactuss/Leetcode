class Solution {
    func findFarmland(_ land: [[Int]]) -> [[Int]] {
        let m = land.count, n = land[0].count
        var result = [[Int]]()
        for r in 0..<m {
            for c in 0..<n where land[r][c] == 1 {
                if r > 0 && land[r - 1][c] == 1 { continue }
                if c > 0 && land[r][c - 1] == 1 { continue }
                var r2 = r, c2 = c
                while r2 + 1 < m && land[r2 + 1][c] == 1 { r2 += 1 }
                while c2 + 1 < n && land[r][c2 + 1] == 1 { c2 += 1 }
                result.append([r, c, r2, c2])
            }
        }
        return result
    }
}
