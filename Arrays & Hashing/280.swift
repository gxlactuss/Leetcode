class Solution {
    func wiggleSort(_ nums: inout [Int]) {
        if nums.count < 2 { return }
        for i in 1..<nums.count {
            if (i % 2 == 1 && nums[i] < nums[i - 1]) || (i % 2 == 0 && nums[i] > nums[i - 1]) {
                nums.swapAt(i, i - 1)
            }
        }
    }
}
