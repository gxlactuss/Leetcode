class RandomizedSet {
    private var values = [Int]()
    private var indices = [Int: Int]()

    init() {}

    func insert(_ val: Int) -> Bool {
        if indices[val] != nil { return false }
        indices[val] = values.count
        values.append(val)
        return true
    }

    func remove(_ val: Int) -> Bool {
        guard let index = indices[val] else { return false }
        let last = values[values.count - 1]
        values[index] = last
        indices[last] = index
        values.removeLast()
        indices[val] = nil
        return true
    }

    func getRandom() -> Int {
        return values[Int.random(in: 0..<values.count)]
    }
}
