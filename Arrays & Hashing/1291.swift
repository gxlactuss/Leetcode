class Solution {
    func sequentialDigits(_ low: Int, _ high: Int) -> [Int] {
        var result = [Int]()
        for length in 2...9 {
            for start in 1...(10 - length) {
                var num = 0
                for d in start..<(start + length) {
                    num = num * 10 + d
                }
                if num > high { return result }
                if num >= low { result.append(num) }
            }
        }
        return result
    }
}
