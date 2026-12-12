class Solution {
    func minRemoveToMakeValid(_ s: String) -> String {
        var chars = Array(s)
        var open = [Int]()
        for i in 0..<chars.count {
            if chars[i] == "(" {
                open.append(i)
            } else if chars[i] == ")" {
                if open.isEmpty {
                    chars[i] = "*"
                } else {
                    open.removeLast()
                }
            }
        }
        for i in open {
            chars[i] = "*"
        }
        return String(chars.filter { $0 != "*" })
    }
}
