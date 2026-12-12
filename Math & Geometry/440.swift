class Solution {
    func findKthNumber(_ n: Int, _ k: Int) -> Int {
        var cur = 1
        var k = k - 1
        while k > 0 {
            var steps = 0
            var first = cur
            var last = cur
            while first <= n {
                steps += min(n, last) - first + 1
                first *= 10
                last = last * 10 + 9
            }
            if steps <= k {
                k -= steps
                cur += 1
            } else {
                k -= 1
                cur *= 10
            }
        }
        return cur
    }
}
