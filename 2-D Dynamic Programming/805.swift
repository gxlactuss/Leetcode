class Solution {
    func splitArraySameAverage(_ nums: [Int]) -> Bool {
        let n = nums.count
        if n == 1 { return false }
        let total = nums.reduce(0, +)
        var possible = false
        for size in 1...(n / 2) where total * size % n == 0 {
            possible = true
            break
        }
        if !possible { return false }
        var sets = [Set<Int>](repeating: [], count: n / 2 + 1)
        sets[0].insert(0)
        for x in nums {
            for size in stride(from: n / 2, through: 1, by: -1) {
                for s in sets[size - 1] {
                    sets[size].insert(s + x)
                }
            }
        }
        for size in 1...(n / 2) where total * size % n == 0 {
            if sets[size].contains(total * size / n) { return true }
        }
        return false
    }
}
