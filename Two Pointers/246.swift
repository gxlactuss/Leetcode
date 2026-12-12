class Solution {
    func isStrobogrammatic(_ num: String) -> Bool {
        let map: [Character: Character] = ["0": "0", "1": "1", "6": "9", "8": "8", "9": "6"]
        let chars = Array(num)
        var l = 0
        var r = chars.count - 1
        while l <= r {
            guard let m = map[chars[l]], m == chars[r] else { return false }
            l += 1
            r -= 1
        }
        return true
    }
}
