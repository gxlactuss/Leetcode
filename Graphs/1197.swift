class Solution {
    func minKnightMoves(_ x: Int, _ y: Int) -> Int {
        let tx = abs(x)
        let ty = abs(y)
        let moves = [[1, 2], [2, 1], [2, -1], [1, -2], [-1, -2], [-2, -1], [-2, 1], [-1, 2]]
        var visited = Set<[Int]>([[0, 0]])
        var queue = [[0, 0]]
        var head = 0
        var steps = 0
        while head < queue.count {
            let end = queue.count
            while head < end {
                let cur = queue[head]
                head += 1
                if cur[0] == tx && cur[1] == ty { return steps }
                for m in moves {
                    let nx = cur[0] + m[0]
                    let ny = cur[1] + m[1]
                    if nx >= -2 && ny >= -2 && nx <= tx + 2 && ny <= ty + 2 && !visited.contains([nx, ny]) {
                        visited.insert([nx, ny])
                        queue.append([nx, ny])
                    }
                }
            }
            steps += 1
        }
        return -1
    }
}
