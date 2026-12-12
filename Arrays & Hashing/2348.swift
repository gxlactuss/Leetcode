class Solution {
    func zeroFilledSubarray(_ nums: [Int]) -> Int {
        var total = 0
        var run = 0
        for x in nums {
            if x == 0 {
                run += 1
                total += run
            } else {
                run = 0
            }
        }
        return total
    }
}
