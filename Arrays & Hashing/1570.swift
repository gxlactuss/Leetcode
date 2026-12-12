class SparseVector {
    private var entries = [(Int, Int)]()

    init(_ nums: [Int]) {
        for (i, v) in nums.enumerated() where v != 0 {
            entries.append((i, v))
        }
    }

    func dotProduct(_ vec: SparseVector) -> Int {
        var i = 0, j = 0, sum = 0
        while i < entries.count && j < vec.entries.count {
            if entries[i].0 == vec.entries[j].0 {
                sum += entries[i].1 * vec.entries[j].1
                i += 1
                j += 1
            } else if entries[i].0 < vec.entries[j].0 {
                i += 1
            } else {
                j += 1
            }
        }
        return sum
    }
}
