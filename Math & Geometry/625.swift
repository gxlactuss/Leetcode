class Solution {
    func smallestFactorization(_ num: Int) -> Int {
        if num < 2 { return num }
        var n = num
        var result = 0
        var place = 1
        for digit in stride(from: 9, through: 2, by: -1) {
            while n % digit == 0 {
                n /= digit
                result += digit * place
                place *= 10
                if result > Int(Int32.max) { return 0 }
            }
        }
        return n == 1 ? result : 0
    }
}
