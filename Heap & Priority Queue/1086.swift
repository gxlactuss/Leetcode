class Solution {
    func highFive(_ items: [[Int]]) -> [[Int]] {
        var scores = [Int: [Int]]()
        for item in items {
            scores[item[0], default: []].append(item[1])
        }
        return scores.keys.sorted().map { id in
            let top = scores[id]!.sorted(by: >).prefix(5)
            return [id, top.reduce(0, +) / 5]
        }
    }
}
