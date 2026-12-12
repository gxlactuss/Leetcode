class Solution {
    func convert(_ s: String, _ numRows: Int) -> String {
        if numRows == 1 || numRows >= s.count { return s }
        var rows = [[Character]](repeating: [], count: numRows)
        var row = 0
        var step = 1
        for c in s {
            rows[row].append(c)
            if row == 0 {
                step = 1
            } else if row == numRows - 1 {
                step = -1
            }
            row += step
        }
        return String(rows.flatMap { $0 })
    }
}
