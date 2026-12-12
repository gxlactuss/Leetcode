class Leaderboard {
    private var scores = [Int: Int]()

    init() {}

    func addScore(_ playerId: Int, _ score: Int) {
        scores[playerId, default: 0] += score
    }

    func top(_ K: Int) -> Int {
        return scores.values.sorted(by: >).prefix(K).reduce(0, +)
    }

    func reset(_ playerId: Int) {
        scores[playerId] = 0
    }
}
