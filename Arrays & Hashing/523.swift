class Solution {
    func checkSubarraySum(_ nums: [Int], _ k: Int) -> Bool {
        var seen: [Int: Int] = [0: -1]
        var sum = 0
        for (i, num) in nums.enumerated() {
            sum = (sum + num) % k
            if let j = seen[sum] {
                if i - j >= 2 { return true }
            } else {
                seen[sum] = i
            }
        }
        return false
    }
}
