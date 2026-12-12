class Solution {
    func reverseWords(_ s: inout [Character]) {
        s.reverse()
        var start = 0
        for i in 0...s.count {
            if i == s.count || s[i] == " " {
                var l = start
                var r = i - 1
                while l < r {
                    s.swapAt(l, r)
                    l += 1
                    r -= 1
                }
                start = i + 1
            }
        }
    }
}
