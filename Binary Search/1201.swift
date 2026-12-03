class Solution {
    func nthUglyNumber(_ n: Int, _ a: Int, _ b: Int, _ c: Int) -> Int {
        func gcd(_ x: Int, _ y: Int) -> Int {
            y == 0 ? x : gcd(y, x % y)
        }
        func lcm(_ x: Int, _ y: Int) -> Int {
            x / gcd(x, y) * y
        }
        let ab = lcm(a, b)
        let bc = lcm(b, c)
        let ac = lcm(a, c)
        let abc = lcm(ab, c)
        var l = 1
        var r = 2_000_000_000
        while l < r {
            let m = (l + r) / 2
            let count = m / a + m / b + m / c - m / ab - m / bc - m / ac + m / abc
            if count >= n {
                r = m
            } else {
                l = m + 1
            }
        }
        return l
    }
}
