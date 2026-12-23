class Solution {
    func minimumOR(_ grid: [[Int]]) -> Int {
        var mask = (1 << 17) - 1
        for bit in stride(from: 16, through: 0, by: -1) {
            let candidate = mask & ~(1 << bit)
            if grid.allSatisfy({ row in row.contains { $0 | candidate == candidate } }) {
                mask = candidate
            }
        }
        return mask
    }
}
