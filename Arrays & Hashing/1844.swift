class Solution {
    func replaceDigits(_ s: String) -> String {
        var chars = Array(s.utf8)
        var i = 1
        while i < chars.count {
            chars[i] = chars[i - 1] + (chars[i] - 48)
            i += 2
        }
        return String(decoding: chars, as: UTF8.self)
    }
}
