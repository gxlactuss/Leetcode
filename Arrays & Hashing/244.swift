class WordDistance {
    private var positions = [String: [Int]]()

    init(_ wordsDict: [String]) {
        for (index, word) in wordsDict.enumerated() {
            positions[word, default: []].append(index)
        }
    }

    func shortest(_ word1: String, _ word2: String) -> Int {
        let a = positions[word1]!
        let b = positions[word2]!
        var i = 0
        var j = 0
        var best = Int.max
        while i < a.count && j < b.count {
            best = min(best, abs(a[i] - b[j]))
            if a[i] < b[j] {
                i += 1
            } else {
                j += 1
            }
        }
        return best
    }
}
