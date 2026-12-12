class Solution {
    func lengthOfLongestSubstringKDistinct(_ s: String, _ k: Int) -> Int {
        if k == 0 { return 0 }
        let chars = Array(s)
        var count = [Character: Int]()
        var left = 0
        var best = 0
        for right in 0..<chars.count {
            count[chars[right], default: 0] += 1
            while count.count > k {
                count[chars[left]]! -= 1
                if count[chars[left]]! == 0 { count[chars[left]] = nil }
                left += 1
            }
            best = max(best, right - left + 1)
        }
        return best
    }
}
