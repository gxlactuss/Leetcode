class Solution {
    func longestPalindrome(_ s: String) -> Int {
        var counts = [Character: Int]()
        for ch in s { counts[ch, default: 0] += 1 }
        var length = 0
        var hasOdd = false
        for v in counts.values {
            length += v / 2 * 2
            if v % 2 == 1 { hasOdd = true }
        }
        return hasOdd ? length + 1 : length
    }
}
