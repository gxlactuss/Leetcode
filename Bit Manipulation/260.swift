class Solution {
    func singleNumber(_ nums: [Int]) -> [Int] {
        var xor = 0
        for num in nums { xor ^= num }
        let bit = xor & -xor
        var a = 0
        var b = 0
        for num in nums {
            if num & bit == 0 {
                a ^= num
            } else {
                b ^= num
            }
        }
        return [a, b]
    }
}
