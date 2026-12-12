class Solution {
    func shortestDistance(_ wordsDict: [String], _ word1: String, _ word2: String) -> Int {
        var i1 = -1
        var i2 = -1
        var best = Int.max
        for (i, word) in wordsDict.enumerated() {
            if word == word1 { i1 = i }
            if word == word2 { i2 = i }
            if i1 >= 0 && i2 >= 0 {
                best = min(best, abs(i1 - i2))
            }
        }
        return best
    }
}
