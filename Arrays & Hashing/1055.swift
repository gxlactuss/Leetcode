class Solution {
    func shortestWay(_ source: String, _ target: String) -> Int {
        let s = Array(source.utf8)
        let t = Array(target.utf8)
        var present = [Bool](repeating: false, count: 256)
        for ch in s { present[Int(ch)] = true }
        var count = 1
        var i = 0
        for ch in t {
            if !present[Int(ch)] { return -1 }
            while i < s.count && s[i] != ch { i += 1 }
            if i == s.count {
                count += 1
                i = 0
                while s[i] != ch { i += 1 }
            }
            i += 1
        }
        return count
    }
}
