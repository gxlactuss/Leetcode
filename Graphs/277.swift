class Solution: Relation {
    func findCelebrity(_ n: Int) -> Int {
        var candidate = 0
        for i in 1..<n {
            if knows(candidate, i) {
                candidate = i
            }
        }
        for i in 0..<n where i != candidate {
            if knows(candidate, i) || !knows(i, candidate) {
                return -1
            }
        }
        return candidate
    }
}
