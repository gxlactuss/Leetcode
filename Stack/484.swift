class Solution {
    func findPermutation(_ s: String) -> [Int] {
        var result = [Int]()
        var stack = [Int]()
        let chars = Array(s)
        for i in 0..<chars.count {
            stack.append(i + 1)
            if chars[i] == "I" {
                while let top = stack.popLast() {
                    result.append(top)
                }
            }
        }
        stack.append(chars.count + 1)
        while let top = stack.popLast() {
            result.append(top)
        }
        return result
    }
}
