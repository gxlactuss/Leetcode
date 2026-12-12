class Solution {
    func integerBreak(_ n: Int) -> Int {
        if n <= 3 { return n - 1 }
        var n = n, result = 1
        while n > 4 {
            result *= 3
            n -= 3
        }
        return result * n
    }
}
