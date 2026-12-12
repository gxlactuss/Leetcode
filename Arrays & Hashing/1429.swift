class FirstUnique {
    private var queue = [Int]()
    private var head = 0
    private var counts = [Int: Int]()

    init(_ nums: [Int]) {
        for n in nums { add(n) }
    }

    func showFirstUnique() -> Int {
        while head < queue.count && counts[queue[head]]! > 1 { head += 1 }
        return head < queue.count ? queue[head] : -1
    }

    func add(_ value: Int) {
        counts[value, default: 0] += 1
        if counts[value] == 1 { queue.append(value) }
    }
}
