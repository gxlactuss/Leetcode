class Solution {
    func findLonelyPixel(_ picture: [[Character]]) -> Int {
        let m = picture.count
        let n = picture[0].count
        var rows = [Int](repeating: 0, count: m)
        var cols = [Int](repeating: 0, count: n)
        for i in 0..<m {
            for j in 0..<n where picture[i][j] == "B" {
                rows[i] += 1
                cols[j] += 1
            }
        }
        var result = 0
        for i in 0..<m {
            for j in 0..<n where picture[i][j] == "B" && rows[i] == 1 && cols[j] == 1 {
                result += 1
            }
        }
        return result
    }
}
