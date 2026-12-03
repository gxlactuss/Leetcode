class Solution {
    func smallestStringWithSwaps(_ s: String, _ pairs: [[Int]]) -> String {
        let chars = Array(s)
        let n = chars.count
        var parent = Array(0..<n)
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        for p in pairs {
            let a = find(p[0])
            let b = find(p[1])
            if a != b {
                parent[a] = b
            }
        }
        var groups = [Int: [Int]]()
        for i in 0..<n {
            groups[find(i), default: []].append(i)
        }
        var res = chars
        for (_, idx) in groups {
            let sorted = idx.map { chars[$0] }.sorted()
            for (k, i) in idx.enumerated() {
                res[i] = sorted[k]
            }
        }
        return String(res)
    }
}
