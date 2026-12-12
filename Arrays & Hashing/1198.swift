class Solution {
    func smallestCommonElement(_ mat: [[Int]]) -> Int {
        var counts = [Int](repeating: 0, count: 10001)
        for row in mat {
            for v in row { counts[v] += 1 }
        }
        for v in 1...10000 where counts[v] == mat.count { return v }
        return -1
    }
}
