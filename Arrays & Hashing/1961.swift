class Solution {
    func isPrefixString(_ s: String, _ words: [String]) -> Bool {
        var index = s.startIndex
        for word in words {
            for ch in word {
                if index == s.endIndex || s[index] != ch {
                    return false
                }
                index = s.index(after: index)
            }
            if index == s.endIndex {
                return true
            }
        }
        return false
    }
}
