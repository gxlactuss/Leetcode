class Solution {
    func multiply(_ mat1: [[Int]], _ mat2: [[Int]]) -> [[Int]] {
        let m = mat1.count
        let k = mat2.count
        let n = mat2[0].count
        var result = [[Int]](repeating: [Int](repeating: 0, count: n), count: m)
        for i in 0..<m {
            for j in 0..<k where mat1[i][j] != 0 {
                for c in 0..<n where mat2[j][c] != 0 {
                    result[i][c] += mat1[i][j] * mat2[j][c]
                }
            }
        }
        return result
    }
}
