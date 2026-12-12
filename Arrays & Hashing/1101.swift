class Solution {
    func earliestAcq(_ logs: [[Int]], _ n: Int) -> Int {
        var parent = Array(0..<n)
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        var groups = n
        for log in logs.sorted(by: { $0[0] < $1[0] }) {
            let a = find(log[1])
            let b = find(log[2])
            if a != b {
                parent[a] = b
                groups -= 1
                if groups == 1 { return log[0] }
            }
        }
        return -1
    }
}
