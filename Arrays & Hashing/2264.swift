class Solution {
    func largestGoodInteger(_ num: String) -> String {
        let chars = Array(num)
        var best: Character? = nil
        if chars.count >= 3 {
            for i in 2..<chars.count where chars[i] == chars[i - 1] && chars[i] == chars[i - 2] {
                if best == nil || chars[i] > best! { best = chars[i] }
            }
        }
        guard let digit = best else { return "" }
        return String(repeating: digit, count: 3)
    }
}
