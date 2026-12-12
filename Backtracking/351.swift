class Solution {
    private var skip = [[Int]](repeating: [Int](repeating: 0, count: 10), count: 10)
    private var visited = [Bool](repeating: false, count: 10)

    func numberOfPatterns(_ m: Int, _ n: Int) -> Int {
        skip[1][3] = 2
        skip[3][1] = 2
        skip[1][7] = 4
        skip[7][1] = 4
        skip[3][9] = 6
        skip[9][3] = 6
        skip[7][9] = 8
        skip[9][7] = 8
        skip[1][9] = 5
        skip[9][1] = 5
        skip[3][7] = 5
        skip[7][3] = 5
        skip[2][8] = 5
        skip[8][2] = 5
        skip[4][6] = 5
        skip[6][4] = 5
        return 4 * count(1, 1, m, n) + 4 * count(2, 1, m, n) + count(5, 1, m, n)
    }

    private func count(_ cur: Int, _ length: Int, _ m: Int, _ n: Int) -> Int {
        var total = length >= m ? 1 : 0
        if length == n { return total }
        visited[cur] = true
        for next in 1...9 where !visited[next] {
            let mid = skip[cur][next]
            if mid == 0 || visited[mid] {
                total += count(next, length + 1, m, n)
            }
        }
        visited[cur] = false
        return total
    }
}
