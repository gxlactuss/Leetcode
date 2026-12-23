class Solution {
    func appealSum(_ s: String) -> Int {
        var lastSeen = [Int](repeating: -1, count: 26)
        var endingHere = 0
        var total = 0
        for (i, c) in s.utf8.enumerated() {
            let letter = Int(c) - 97
            endingHere += i - lastSeen[letter]
            lastSeen[letter] = i
            total += endingHere
        }
        return total
    }
}
