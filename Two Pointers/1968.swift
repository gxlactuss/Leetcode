class Solution {
    func rearrangeArray(_ nums: [Int]) -> [Int] {
        let a = nums.sorted()
        let half = (a.count + 1) / 2
        var result = [Int]()
        for i in 0..<half {
            result.append(a[i])
            if half + i < a.count { result.append(a[half + i]) }
        }
        return result
    }
}
