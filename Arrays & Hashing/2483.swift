class Solution {
    func bestClosingTime(_ customers: String) -> Int {
        var score = 0
        var best = 0
        var hour = 0
        for (i, ch) in customers.enumerated() {
            score += ch == "Y" ? 1 : -1
            if score > best {
                best = score
                hour = i + 1
            }
        }
        return hour
    }
}
