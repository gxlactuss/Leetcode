class Solution {
    func findAllConcatenatedWordsInADict(_ words: [String]) -> [String] {
        var dict = Set(words)
        var result = [String]()
        func canForm(_ chars: [Character]) -> Bool {
            let n = chars.count
            if n == 0 { return false }
            var dp = [Bool](repeating: false, count: n + 1)
            dp[0] = true
            for i in 1...n {
                for j in 0..<i where dp[j] {
                    if dict.contains(String(chars[j..<i])) {
                        dp[i] = true
                        break
                    }
                }
            }
            return dp[n]
        }
        for word in words.sorted(by: { $0.count < $1.count }) {
            if word.isEmpty { continue }
            dict.remove(word)
            if canForm(Array(word)) { result.append(word) }
            dict.insert(word)
        }
        return result
    }
}
