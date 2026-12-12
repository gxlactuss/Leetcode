class Solution {
    func verifyPreorder(_ preorder: [Int]) -> Bool {
        var stack = [Int]()
        var lowerBound = Int.min
        for value in preorder {
            if value < lowerBound { return false }
            while let top = stack.last, top < value {
                lowerBound = stack.removeLast()
            }
            stack.append(value)
        }
        return true
    }
}
