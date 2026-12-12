class Solution {
    func countCharacters(_ words: [String], _ chars: String) -> Int {
        var available = [Character: Int]()
        for c in chars { available[c, default: 0] += 1 }
        var total = 0
        for word in words {
            var need = [Character: Int]()
            for c in word { need[c, default: 0] += 1 }
            if need.allSatisfy({ available[$0.key, default: 0] >= $0.value }) {
                total += word.count
            }
        }
        return total
    }
}
