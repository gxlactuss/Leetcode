class TicTacToe {
    private let n: Int
    private var rows: [Int]
    private var cols: [Int]
    private var diag = 0
    private var anti = 0

    init(_ n: Int) {
        self.n = n
        rows = [Int](repeating: 0, count: n)
        cols = [Int](repeating: 0, count: n)
    }

    func move(_ row: Int, _ col: Int, _ player: Int) -> Int {
        let d = player == 1 ? 1 : -1
        rows[row] += d
        cols[col] += d
        if row == col { diag += d }
        if row + col == n - 1 { anti += d }
        if abs(rows[row]) == n || abs(cols[col]) == n || abs(diag) == n || abs(anti) == n {
            return player
        }
        return 0
    }
}
