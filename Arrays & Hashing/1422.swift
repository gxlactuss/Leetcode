class Solution {
    func maxScore(_ s: String) -> Int {
        let chars = Array(s)
        var ones = chars.filter { $0 == "1" }.count
        var zeros = 0, best = Int.min
        for i in 0..<(chars.count - 1) {
            if chars[i] == "0" { zeros += 1 } else { ones -= 1 }
            best = max(best, zeros + ones)
        }
        return best
    }
}
