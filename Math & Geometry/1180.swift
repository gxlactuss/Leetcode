class Solution {
    func countLetters(_ s: String) -> Int {
        var total = 0
        var run = 0
        var previous: Character? = nil
        for c in s {
            run = c == previous ? run + 1 : 1
            total += run
            previous = c
        }
        return total
    }
}
