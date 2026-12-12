class Solution {
    func findMaxAverage(_ nums: [Int], _ k: Int) -> Double {
        var lo = Double(nums.min()!)
        var hi = Double(nums.max()!)
        let n = nums.count
        while hi - lo > 1e-7 {
            let mid = (lo + hi) / 2
            var sum = 0.0
            for i in 0..<k { sum += Double(nums[i]) - mid }
            var found = sum >= 0
            if !found {
                var prefix = 0.0
                var minPrefix = 0.0
                for i in k..<n {
                    sum += Double(nums[i]) - mid
                    prefix += Double(nums[i - k]) - mid
                    minPrefix = min(minPrefix, prefix)
                    if sum - minPrefix >= 0 {
                        found = true
                        break
                    }
                }
            }
            if found { lo = mid } else { hi = mid }
        }
        return lo
    }
}
