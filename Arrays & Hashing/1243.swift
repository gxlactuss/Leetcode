class Solution {
    func transformArray(_ arr: [Int]) -> [Int] {
        var a = arr
        var changed = true
        while changed {
            changed = false
            let prev = a
            for i in 1..<(a.count - 1) {
                if prev[i] < prev[i - 1] && prev[i] < prev[i + 1] {
                    a[i] += 1
                    changed = true
                } else if prev[i] > prev[i - 1] && prev[i] > prev[i + 1] {
                    a[i] -= 1
                    changed = true
                }
            }
        }
        return a
    }
}
