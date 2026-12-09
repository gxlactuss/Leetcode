class Solution {
    func resultingString(_ s: String) -> String {
        var stack = [UInt8]()
        for c in s.utf8 {
            if let top = stack.last {
                let diff = abs(Int(top) - Int(c))
                if diff == 1 || diff == 25 {
                    stack.removeLast()
                    continue
                }
            }
            stack.append(c)
        }
        return String(decoding: stack, as: UTF8.self)
    }
}
