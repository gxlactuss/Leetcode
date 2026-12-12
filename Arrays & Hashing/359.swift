class Logger {
    private var lastPrinted = [String: Int]()

    init() {
    }

    func shouldPrintMessage(_ timestamp: Int, _ message: String) -> Bool {
        if let last = lastPrinted[message], timestamp - last < 10 {
            return false
        }
        lastPrinted[message] = timestamp
        return true
    }
}
