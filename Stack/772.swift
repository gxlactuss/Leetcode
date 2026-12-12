class Solution {
    func calculate(_ s: String) -> Int {
        let chars = Array(s.filter { $0 != " " })
        var index = 0

        func expression() -> Int {
            var stack = [Int]()
            var sign: Character = "+"
            var number = 0
            while index < chars.count {
                let c = chars[index]
                if c.isNumber {
                    number = number * 10 + Int(String(c))!
                    index += 1
                } else if c == "(" {
                    index += 1
                    number = expression()
                } else {
                    apply(&stack, sign, number)
                    if c == ")" {
                        index += 1
                        return stack.reduce(0, +)
                    }
                    sign = c
                    number = 0
                    index += 1
                }
            }
            apply(&stack, sign, number)
            return stack.reduce(0, +)
        }

        func apply(_ stack: inout [Int], _ sign: Character, _ number: Int) {
            switch sign {
            case "+": stack.append(number)
            case "-": stack.append(-number)
            case "*": stack.append(stack.removeLast() * number)
            default: stack.append(stack.removeLast() / number)
            }
        }

        return expression()
    }
}
