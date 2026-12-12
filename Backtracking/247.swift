class Solution {
    func findStrobogrammatic(_ n: Int) -> [String] {
        func build(_ m: Int, _ outer: Bool) -> [String] {
            if m == 0 { return [""] }
            if m == 1 { return ["0", "1", "8"] }
            var result = [String]()
            for mid in build(m - 2, false) {
                if !outer { result.append("0" + mid + "0") }
                result.append("1" + mid + "1")
                result.append("6" + mid + "9")
                result.append("8" + mid + "8")
                result.append("9" + mid + "6")
            }
            return result
        }
        return build(n, true)
    }
}
