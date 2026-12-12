class Solution {
    func makeEqual(_ words: [String]) -> Bool {
        var count = [Character: Int]()
        for word in words {
            for c in word { count[c, default: 0] += 1 }
        }
        return count.values.allSatisfy { $0 % words.count == 0 }
    }
}
