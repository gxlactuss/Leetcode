class Solution {
    func validWordSquare(_ words: [String]) -> Bool {
        let grid = words.map { Array($0) }
        for i in 0..<grid.count {
            for j in 0..<grid[i].count {
                if j >= grid.count || i >= grid[j].count || grid[i][j] != grid[j][i] {
                    return false
                }
            }
        }
        return true
    }
}
