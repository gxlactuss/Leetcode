class LogSystem {
    private var logs = [(Int, String)]()
    private let lengths = ["Year": 4, "Month": 7, "Day": 10, "Hour": 13, "Minute": 16, "Second": 19]

    init() {}

    func put(_ id: Int, _ timestamp: String) {
        logs.append((id, timestamp))
    }

    func retrieve(_ start: String, _ end: String, _ granularity: String) -> [Int] {
        let length = lengths[granularity]!
        let low = String(start.prefix(length))
        let high = String(end.prefix(length))
        var result = [Int]()
        for (id, timestamp) in logs {
            let key = String(timestamp.prefix(length))
            if key >= low && key <= high {
                result.append(id)
            }
        }
        return result
    }
}
