class Solution {
    func numWays(_ n: Int, _ k: Int) -> Int {
        if n == 1 { return k }
        var same = k
        var diff = k * (k - 1)
        var i = 3
        while i <= n {
            let newSame = diff
            let newDiff = (same + diff) * (k - 1)
            same = newSame
            diff = newDiff
            i += 1
        }
        return same + diff
    }
}
