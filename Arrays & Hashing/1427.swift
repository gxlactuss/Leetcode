class Solution {
    func stringShift(_ s: String, _ shift: [[Int]]) -> String {
        var net = 0
        for op in shift {
            net += op[0] == 0 ? -op[1] : op[1]
        }
        let chars = Array(s)
        let n = chars.count
        let k = ((net % n) + n) % n
        return String(chars[(n - k)...] + chars[..<(n - k)])
    }
}
