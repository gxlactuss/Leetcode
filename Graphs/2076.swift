class Solution {
    func friendRequests(_ n: Int, _ restrictions: [[Int]], _ requests: [[Int]]) -> [Bool] {
        var parent = Array(0..<n)
        func find(_ x: Int) -> Int {
            var x = x
            while parent[x] != x {
                parent[x] = parent[parent[x]]
                x = parent[x]
            }
            return x
        }
        return requests.map { request in
            let a = find(request[0])
            let b = find(request[1])
            if a == b { return true }
            let blocked = restrictions.contains { pair in
                let x = find(pair[0])
                let y = find(pair[1])
                return (x == a && y == b) || (x == b && y == a)
            }
            if !blocked { parent[a] = b }
            return !blocked
        }
    }
}
