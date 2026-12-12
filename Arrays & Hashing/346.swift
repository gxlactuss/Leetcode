class MovingAverage {
    private let size: Int
    private var window = [Int](repeating: 0, count: 0)
    private var head = 0
    private var sum = 0

    init(_ size: Int) {
        self.size = size
    }

    func next(_ val: Int) -> Double {
        window.append(val)
        sum += val
        if window.count - head > size {
            sum -= window[head]
            head += 1
        }
        if head > 1024 && head * 2 > window.count {
            window.removeFirst(head)
            head = 0
        }
        return Double(sum) / Double(window.count - head)
    }
}
