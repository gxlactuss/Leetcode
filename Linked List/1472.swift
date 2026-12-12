class BrowserHistory {
    private var history: [String]
    private var current = 0
    private var last = 0

    init(_ homepage: String) {
        history = [homepage]
    }

    func visit(_ url: String) {
        current += 1
        if current < history.count {
            history[current] = url
        } else {
            history.append(url)
        }
        last = current
    }

    func back(_ steps: Int) -> String {
        current = max(0, current - steps)
        return history[current]
    }

    func forward(_ steps: Int) -> String {
        current = min(last, current + steps)
        return history[current]
    }
}
