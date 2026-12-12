class Solution {
    func commonChars(_ words: [String]) -> [String] {
        var minCount = Array(repeating: Int.max, count: 26)
        let base = Character("a").asciiValue!
        for word in words {
            var count = Array(repeating: 0, count: 26)
            for c in word.utf8 { count[Int(c - base)] += 1 }
            for i in 0..<26 { minCount[i] = min(minCount[i], count[i]) }
        }
        var result = [String]()
        for i in 0..<26 {
            let c = String(UnicodeScalar(UInt8(i) + base))
            result.append(contentsOf: Array(repeating: c, count: minCount[i]))
        }
        return result
    }
}
