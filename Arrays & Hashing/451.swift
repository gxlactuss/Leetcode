class Solution {
    func frequencySort(_ s: String) -> String {
        var freq = [Character: Int]()
        for c in s { freq[c, default: 0] += 1 }
        return freq.sorted { $0.value > $1.value }
            .map { String(repeating: $0.key, count: $0.value) }
            .joined()
    }
}
