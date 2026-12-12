class Solution {
    func maxProduct(_ nums: [Int]) -> Int {
        let limit = 100_000
        var first = 0
        var second = 0
        for num in nums {
            let value = abs(num)
            if value > first {
                second = first
                first = value
            } else if value > second {
                second = value
            }
        }
        return limit * first * second
    }
}
