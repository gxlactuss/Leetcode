class Solution {
    func maxFrequency(_ nums: [Int], _ k: Int) -> Int {
        let base = nums.filter { $0 == k }.count
        var best = 0
        for v in Set(nums) where v != k {
            var cur = 0
            for x in nums {
                if x == v {
                    cur += 1
                } else if x == k {
                    cur -= 1
                }
                if cur < 0 { cur = 0 }
                best = max(best, cur)
            }
        }
        return base + best
    }
}
