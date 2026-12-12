class PhoneDirectory {
    private var available: [Int]
    private var isFree: [Bool]

    init(_ maxNumbers: Int) {
        available = Array((0..<maxNumbers).reversed())
        isFree = [Bool](repeating: true, count: maxNumbers)
    }

    func get() -> Int {
        guard let number = available.popLast() else { return -1 }
        isFree[number] = false
        return number
    }

    func check(_ number: Int) -> Bool {
        return isFree[number]
    }

    func release(_ number: Int) {
        if !isFree[number] {
            isFree[number] = true
            available.append(number)
        }
    }
}
