class Solution {
    func candyCrush(_ board: [[Int]]) -> [[Int]] {
        var b = board
        let m = b.count
        let n = b[0].count
        while true {
            var crush = [[Bool]](repeating: [Bool](repeating: false, count: n), count: m)
            var found = false
            for i in 0..<m {
                for j in 0..<n where b[i][j] != 0 {
                    let v = abs(b[i][j])
                    if j + 2 < n && abs(b[i][j + 1]) == v && abs(b[i][j + 2]) == v {
                        crush[i][j] = true
                        crush[i][j + 1] = true
                        crush[i][j + 2] = true
                        found = true
                    }
                    if i + 2 < m && abs(b[i + 1][j]) == v && abs(b[i + 2][j]) == v {
                        crush[i][j] = true
                        crush[i + 1][j] = true
                        crush[i + 2][j] = true
                        found = true
                    }
                }
            }
            if !found { break }
            for j in 0..<n {
                var write = m - 1
                var i = m - 1
                while i >= 0 {
                    if !crush[i][j] {
                        b[write][j] = b[i][j]
                        write -= 1
                    }
                    i -= 1
                }
                while write >= 0 {
                    b[write][j] = 0
                    write -= 1
                }
            }
        }
        return b
    }
}
