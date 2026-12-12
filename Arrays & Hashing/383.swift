class Solution {
    func canConstruct(_ ransomNote: String, _ magazine: String) -> Bool {
        var count = [Character: Int]()
        for c in magazine {
            count[c, default: 0] += 1
        }
        for c in ransomNote {
            let left = count[c, default: 0]
            if left == 0 { return false }
            count[c] = left - 1
        }
        return true
    }
}
