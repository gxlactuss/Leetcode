class Solution {
    func minDeletion(_ s: String, _ k: Int) -> Int {
        var freq = [Character: Int]()
        for ch in s {
            freq[ch, default: 0] += 1
        }
        let sorted = freq.values.sorted()
        guard sorted.count > k else { return 0 }
        return sorted.prefix(sorted.count - k).reduce(0, +)
    }
}
