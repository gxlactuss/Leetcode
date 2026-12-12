class Solution {
    func countConsistentStrings(_ allowed: String, _ words: [String]) -> Int {
        let set = Set(allowed)
        return words.filter { $0.allSatisfy { set.contains($0) } }.count
    }
}
