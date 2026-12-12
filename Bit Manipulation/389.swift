class Solution {
    func findTheDifference(_ s: String, _ t: String) -> Character {
        var xor: UInt32 = 0
        for scalar in s.unicodeScalars { xor ^= scalar.value }
        for scalar in t.unicodeScalars { xor ^= scalar.value }
        return Character(UnicodeScalar(xor)!)
    }
}
