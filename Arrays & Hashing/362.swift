class HitCounter {
    private var times = [Int]()
    private var head = 0

    init() {}

    func hit(_ timestamp: Int) {
        times.append(timestamp)
    }

    func getHits(_ timestamp: Int) -> Int {
        while head < times.count && times[head] <= timestamp - 300 {
            head += 1
        }
        return times.count - head
    }
}
