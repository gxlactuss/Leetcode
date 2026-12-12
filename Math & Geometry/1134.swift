class Solution {
    func isArmstrong(_ n: Int) -> Bool {
        let digits = String(n).compactMap { $0.wholeNumberValue }
        let k = digits.count
        var total = 0
        for d in digits {
            var p = 1
            for _ in 0..<k { p *= d }
            total += p
        }
        return total == n
    }
}
