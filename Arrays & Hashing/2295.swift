class Solution {
    func arrayChange(_ nums: [Int], _ operations: [[Int]]) -> [Int] {
        var result = nums
        var position = [Int: Int]()
        for (index, value) in nums.enumerated() {
            position[value] = index
        }
        for operation in operations {
            let index = position.removeValue(forKey: operation[0])!
            result[index] = operation[1]
            position[operation[1]] = index
        }
        return result
    }
}
