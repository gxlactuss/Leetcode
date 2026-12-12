class Solution {
    func checkPossibility(_ nums: [Int]) -> Bool {
        var a = nums
        var changed = false
        for i in 1..<a.count where a[i - 1] > a[i] {
            if changed { return false }
            changed = true
            if i >= 2 && a[i - 2] > a[i] {
                a[i] = a[i - 1]
            } else {
                a[i - 1] = a[i]
            }
        }
        return true
    }
}
