class Solution {
    func rotateTheBox(_ boxGrid: [[Character]]) -> [[Character]] {
        let m = boxGrid.count
        let n = boxGrid[0].count
        var result = [[Character]](repeating: [Character](repeating: ".", count: m), count: n)
        for i in 0..<m {
            var pos = n - 1
            for j in stride(from: n - 1, through: 0, by: -1) {
                let ch = boxGrid[i][j]
                if ch == "*" {
                    result[j][m - 1 - i] = "*"
                    pos = j - 1
                } else if ch == "#" {
                    result[pos][m - 1 - i] = "#"
                    pos -= 1
                }
            }
        }
        return result
    }
}
