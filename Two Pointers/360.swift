class Solution {
    func sortTransformedArray(_ nums: [Int], _ a: Int, _ b: Int, _ c: Int) -> [Int] {
        func f(_ x: Int) -> Int { a * x * x + b * x + c }
        let n = nums.count
        var result = [Int](repeating: 0, count: n)
        var l = 0, r = n - 1
        var idx = a >= 0 ? n - 1 : 0
        while l <= r {
            let fl = f(nums[l]), fr = f(nums[r])
            if a >= 0 {
                if fl > fr {
                    result[idx] = fl
                    l += 1
                } else {
                    result[idx] = fr
                    r -= 1
                }
                idx -= 1
            } else {
                if fl < fr {
                    result[idx] = fl
                    l += 1
                } else {
                    result[idx] = fr
                    r -= 1
                }
                idx += 1
            }
        }
        return result
    }
}
