class Solution {
    func maximumNumberOfOnes(_ width: Int, _ height: Int, _ sideLength: Int, _ maxOnes: Int) -> Int {
        var counts = [Int]()
        for i in 0..<sideLength {
            for j in 0..<sideLength {
                let rows = (height - i + sideLength - 1) / sideLength
                let cols = (width - j + sideLength - 1) / sideLength
                counts.append(rows * cols)
            }
        }
        counts.sort(by: >)
        return counts.prefix(maxOnes).reduce(0, +)
    }
}
