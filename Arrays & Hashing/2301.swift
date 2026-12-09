class Solution {
    func matchReplacement(_ s: String, _ sub: String, _ mappings: [[Character]]) -> Bool {
        let text = Array(s.utf8)
        let pattern = Array(sub.utf8)
        var allowed = [[Bool]](repeating: [Bool](repeating: false, count: 128), count: 128)
        for mapping in mappings {
            allowed[Int(mapping[0].asciiValue!)][Int(mapping[1].asciiValue!)] = true
        }
        let n = text.count
        let m = pattern.count
        if m > n { return false }
        for start in 0...(n - m) {
            var matched = true
            for j in 0..<m {
                let a = Int(pattern[j])
                let b = Int(text[start + j])
                if a != b && !allowed[a][b] {
                    matched = false
                    break
                }
            }
            if matched { return true }
        }
        return false
    }
}
