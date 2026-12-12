class Solution {
    func trap(_ height: [Int]) -> Int {
        var l = 0
        var r = height.count - 1
        var leftMax = 0
        var rightMax = 0
        var water = 0
        while l < r {
            if height[l] < height[r] {
                leftMax = max(leftMax, height[l])
                water += leftMax - height[l]
                l += 1
            } else {
                rightMax = max(rightMax, height[r])
                water += rightMax - height[r]
                r -= 1
            }
        }
        return water
    }
}
