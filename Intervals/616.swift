class Solution {
    func addBoldTag(_ s: String, _ words: [String]) -> String {
        let chars = Array(s)
        let n = chars.count
        var diff = [Int](repeating: 0, count: n + 1)
        for word in words {
            let w = Array(word)
            if w.isEmpty || w.count > n { continue }
            for i in 0...(n - w.count) {
                var match = true
                for k in 0..<w.count where chars[i + k] != w[k] {
                    match = false
                    break
                }
                if match {
                    diff[i] += 1
                    diff[i + w.count] -= 1
                }
            }
        }
        var result = ""
        var cover = 0
        var open = false
        for i in 0..<n {
            cover += diff[i]
            if cover > 0 && !open {
                result += "<b>"
                open = true
            } else if cover == 0 && open {
                result += "</b>"
                open = false
            }
            result.append(chars[i])
        }
        if open { result += "</b>" }
        return result
    }
}
