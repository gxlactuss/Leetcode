class Solution {
    func rearrangeString(_ s: String, _ k: Int) -> String {
        if k <= 1 { return s }
        let bytes = Array(s.utf8)
        var count = [Int](repeating: 0, count: 26)
        for b in bytes { count[Int(b) - 97] += 1 }
        var available = [Int](repeating: 0, count: 26)
        var result = [UInt8]()
        for i in 0..<bytes.count {
            var best = -1
            for c in 0..<26 where count[c] > 0 && available[c] <= i {
                if best == -1 || count[c] > count[best] { best = c }
            }
            if best == -1 { return "" }
            result.append(UInt8(best + 97))
            count[best] -= 1
            available[best] = i + k
        }
        return String(decoding: result, as: UTF8.self)
    }
}
