class Solution {
    func encode(_ s: String) -> String {
        let a = Array(s)
        let n = a.count
        var dp = Array(repeating: Array(repeating: "", count: n), count: n)
        for len in stride(from: 1, through: n, by: 1) {
            for i in 0...(n - len) {
                let j = i + len - 1
                dp[i][j] = String(a[i...j])
                if len < 5 { continue }
                for k in i..<j {
                    let cand = dp[i][k] + dp[k + 1][j]
                    if cand.count < dp[i][j].count { dp[i][j] = cand }
                }
                var period = len
                for p in 1..<len where len % p == 0 {
                    var ok = true
                    for t in 0..<(len - p) where a[i + t] != a[i + t + p] {
                        ok = false
                        break
                    }
                    if ok {
                        period = p
                        break
                    }
                }
                if period < len {
                    let cand = "\(len / period)[\(dp[i][i + period - 1])]"
                    if cand.count < dp[i][j].count { dp[i][j] = cand }
                }
            }
        }
        return n == 0 ? "" : dp[0][n - 1]
    }
}
