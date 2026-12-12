class Solution {
    func leftmostColumnWithOne(_ binaryMatrix: BinaryMatrix) -> Int {
        let dimensions = binaryMatrix.dimensions()
        let rows = dimensions[0]
        let cols = dimensions[1]
        var row = 0
        var col = cols - 1
        var answer = -1
        while row < rows && col >= 0 {
            if binaryMatrix.get(row, col) == 1 {
                answer = col
                col -= 1
            } else {
                row += 1
            }
        }
        return answer
    }
}
