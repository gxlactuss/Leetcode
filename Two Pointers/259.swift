class Solution {
    func threeSumSmaller(_ nums: [Int], _ target: Int) -> Int {
        let a = nums.sorted()
        var count = 0
        for i in 0..<max(0, a.count - 2) {
            var l = i + 1, r = a.count - 1
            while l < r {
                if a[i] + a[l] + a[r] < target {
                    count += r - l
                    l += 1
                } else {
                    r -= 1
                }
            }
        }
        return count
    }
}
