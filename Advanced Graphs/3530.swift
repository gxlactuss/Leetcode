class Solution {
    func maxProfit(_ n: Int, _ edges: [[Int]], _ score: [Int]) -> Int {
        var needs = Array(repeating: 0, count: n)
        for edge in edges {
            needs[edge[1]] |= 1 << edge[0]
        }

        let full = (1 << n) - 1
        var best = Array(repeating: -1, count: full + 1)
        best[0] = 0

        for done in 0..<full where best[done] >= 0 {
            let position = done.nonzeroBitCount + 1
            for node in 0..<n {
                let bit = 1 << node
                if done & bit == 0 && done & needs[node] == needs[node] {
                    let profit = best[done] + score[node] * position
                    best[done | bit] = max(best[done | bit], profit)
                }
            }
        }
        return best[full]
    }
}
