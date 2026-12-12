class Solution {
    func canSeePersonsCount(_ heights: [Int]) -> [Int] {
        var result = [Int](repeating: 0, count: heights.count)
        var stack = [Int]()
        for i in stride(from: heights.count - 1, through: 0, by: -1) {
            while let top = stack.last, top < heights[i] {
                stack.removeLast()
                result[i] += 1
            }
            if !stack.isEmpty { result[i] += 1 }
            stack.append(heights[i])
        }
        return result
    }
}
