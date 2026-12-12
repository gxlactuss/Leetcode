class Solution {
    func ipToCIDR(_ ip: String, _ n: Int) -> [String] {
        let parts = ip.split(separator: ".").map { Int($0)! }
        var start = 0
        for p in parts { start = start * 256 + p }
        func toIP(_ x: Int) -> String {
            "\((x >> 24) & 255).\((x >> 16) & 255).\((x >> 8) & 255).\(x & 255)"
        }
        var remaining = n
        var result = [String]()
        while remaining > 0 {
            var step = start & -start
            if start == 0 { step = 1 << 32 }
            while step > remaining { step >>= 1 }
            result.append("\(toIP(start))/\(32 - step.trailingZeroBitCount)")
            start += step
            remaining -= step
        }
        return result
    }
}
