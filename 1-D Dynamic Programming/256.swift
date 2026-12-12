class Solution {
    func minCost(_ costs: [[Int]]) -> Int {
        var r = 0, g = 0, b = 0
        for c in costs {
            let nr = c[0] + min(g, b)
            let ng = c[1] + min(r, b)
            let nb = c[2] + min(r, g)
            r = nr
            g = ng
            b = nb
        }
        return min(r, g, b)
    }
}
