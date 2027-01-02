class Solution {
    func secondHighest(_ s: String) -> Int {
        var largest = -1
        var second = -1
        for character in s {
            guard let digit = character.wholeNumberValue else { continue }
            if digit > largest {
                second = largest
                largest = digit
            } else if digit < largest && digit > second {
                second = digit
            }
        }
        return second
    }
}
