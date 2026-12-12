class Solution {
    func parseTernary(_ expression: String) -> String {
        var stack = [Character]()
        for c in expression.reversed() {
            if stack.last == "?" {
                stack.removeLast()
                let trueValue = stack.removeLast()
                stack.removeLast()
                let falseValue = stack.removeLast()
                stack.append(c == "T" ? trueValue : falseValue)
            } else {
                stack.append(c)
            }
        }
        return String(stack[0])
    }
}
