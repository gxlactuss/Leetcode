class Solution {
    func generate(_ numRows: Int) -> [[Int]] {
        var rows = [[Int]]()
        for i in 0..<numRows {
            var row = [Int](repeating: 1, count: i + 1)
            if i > 1 {
                for j in 1..<i {
                    row[j] = rows[i - 1][j - 1] + rows[i - 1][j]
                }
            }
            rows.append(row)
        }
        return rows
    }
}
