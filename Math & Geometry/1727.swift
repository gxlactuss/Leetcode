class Solution {
    func largestSubmatrix(_ matrix: [[Int]]) -> Int {
        let m = matrix.count
        let n = matrix[0].count
        var heights = [Int](repeating: 0, count: n)
        var best = 0
        for i in 0..<m {
            for j in 0..<n {
                heights[j] = matrix[i][j] == 0 ? 0 : heights[j] + 1
            }
            let sorted = heights.sorted(by: >)
            for (j, h) in sorted.enumerated() {
                best = max(best, h * (j + 1))
            }
        }
        return best
    }
}
