class Solution {
    func specialArray(_ nums: [Int]) -> Int {
        let sorted = nums.sorted(by: >)
        for x in 1...sorted.count {
            if sorted[x - 1] >= x && (x == sorted.count || sorted[x] < x) {
                return x
            }
        }
        return -1
    }
}
