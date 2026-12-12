class Solution {
    func getRow(_ rowIndex: Int) -> [Int] {
        var row = [Int](repeating: 1, count: rowIndex + 1)
        if rowIndex >= 2 {
            for i in 2...rowIndex {
                for j in stride(from: i - 1, to: 0, by: -1) {
                    row[j] += row[j - 1]
                }
            }
        }
        return row
    }
}
