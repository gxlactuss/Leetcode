class Solution {
    func subArrayRanges(_ nums: [Int]) -> Int {
        var maxSum = 0
        var minSum = 0
        var stack = [Int]()

        for i in 0...nums.count {
            let current = i < nums.count ? nums[i] : Int.max
            while let top = stack.last, nums[top] <= current {
                stack.removeLast()
                let left = stack.last ?? -1
                maxSum += nums[top] * (top - left) * (i - top)
            }
            stack.append(i)
        }

        stack.removeAll()

        for i in 0...nums.count {
            let current = i < nums.count ? nums[i] : Int.min
            while let top = stack.last, nums[top] >= current {
                stack.removeLast()
                let left = stack.last ?? -1
                minSum += nums[top] * (top - left) * (i - top)
            }
            stack.append(i)
        }

        return maxSum - minSum
    }
}
