class Solution {
    func guessMajority(_ reader: ArrayReader) -> Int {
        let n = reader.length()
        let base = reader.query(0, 1, 2, 3)
        let shifted = reader.query(1, 2, 3, 4)
        var sameCount = 1
        var diffCount = 0
        var sameIndex = 0
        var diffIndex = -1
        func record(_ index: Int, _ same: Bool) {
            if same {
                sameCount += 1
                sameIndex = index
            } else {
                diffCount += 1
                diffIndex = index
            }
        }
        record(4, base == shifted)
        record(1, reader.query(0, 2, 3, 4) == shifted)
        record(2, reader.query(0, 1, 3, 4) == shifted)
        record(3, reader.query(0, 1, 2, 4) == shifted)
        if n > 5 {
            for i in 5..<n {
                record(i, reader.query(1, 2, 3, i) == base)
            }
        }
        if sameCount == diffCount { return -1 }
        return sameCount > diffCount ? sameIndex : diffIndex
    }
}
