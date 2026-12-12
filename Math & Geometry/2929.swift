class Solution {
    func distributeCandies(_ n: Int, _ limit: Int) -> Int {
        var total = 0
        for a in 0...min(n, limit) {
            let rest = n - a
            let lo = max(0, rest - limit)
            let hi = min(rest, limit)
            if hi >= lo { total += hi - lo + 1 }
        }
        return total
    }
}
