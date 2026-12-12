class Solution {
    func findCircleNum(_ isConnected: [[Int]]) -> Int {
        let n = isConnected.count
        var parent = Array(0..<n)
        var count = n
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        for i in 0..<n {
            for j in (i + 1)..<n where isConnected[i][j] == 1 {
                let a = find(i)
                let b = find(j)
                if a != b {
                    parent[a] = b
                    count -= 1
                }
            }
        }
        return count
    }
}
