class Solution {
    func lengthOfLongestSubstringTwoDistinct(_ s: String) -> Int {
        let chars = Array(s)
        var counts = [Character: Int]()
        var left = 0
        var best = 0
        for right in 0..<chars.count {
            counts[chars[right], default: 0] += 1
            while counts.count > 2 {
                let c = chars[left]
                counts[c]! -= 1
                if counts[c] == 0 { counts[c] = nil }
                left += 1
            }
            best = max(best, right - left + 1)
        }
        return best
    }
}
