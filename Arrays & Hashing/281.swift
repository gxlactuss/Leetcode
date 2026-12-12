class ZigzagIterator {
    private let lists: [[Int]]
    private var positions = [0, 0]
    private var turn = 0

    init(_ v1: [Int], _ v2: [Int]) {
        lists = [v1, v2]
    }

    func next() -> Int {
        if positions[turn] >= lists[turn].count { turn = 1 - turn }
        let value = lists[turn][positions[turn]]
        positions[turn] += 1
        turn = 1 - turn
        return value
    }

    func hasNext() -> Bool {
        return positions[0] < lists[0].count || positions[1] < lists[1].count
    }
}
