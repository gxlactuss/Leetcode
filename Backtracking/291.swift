class Solution {
    func wordPatternMatch(_ pattern: String, _ s: String) -> Bool {
        let p = Array(pattern)
        let str = Array(s)
        var map = [Character: [Character]]()
        var used = Set<[Character]>()

        func dfs(_ i: Int, _ j: Int) -> Bool {
            if i == p.count { return j == str.count }
            if str.count - j < p.count - i { return false }
            let ch = p[i]
            if let word = map[ch] {
                if j + word.count > str.count { return false }
                for k in 0..<word.count where str[j + k] != word[k] {
                    return false
                }
                return dfs(i + 1, j + word.count)
            }
            var end = j + 1
            while end <= str.count {
                let word = Array(str[j..<end])
                if !used.contains(word) {
                    map[ch] = word
                    used.insert(word)
                    if dfs(i + 1, end) { return true }
                    map[ch] = nil
                    used.remove(word)
                }
                end += 1
            }
            return false
        }

        return dfs(0, 0)
    }
}
