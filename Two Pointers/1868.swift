class Solution {
    func findRLEArray(_ encoded1: [[Int]], _ encoded2: [[Int]]) -> [[Int]] {
        var result = [[Int]]()
        var i = 0
        var j = 0
        var left1 = encoded1[0][1]
        var left2 = encoded2[0][1]
        while i < encoded1.count && j < encoded2.count {
            let count = min(left1, left2)
            let product = encoded1[i][0] * encoded2[j][0]
            if let last = result.last, last[0] == product {
                result[result.count - 1][1] += count
            } else {
                result.append([product, count])
            }
            left1 -= count
            left2 -= count
            if left1 == 0 {
                i += 1
                if i < encoded1.count { left1 = encoded1[i][1] }
            }
            if left2 == 0 {
                j += 1
                if j < encoded2.count { left2 = encoded2[j][1] }
            }
        }
        return result
    }
}
