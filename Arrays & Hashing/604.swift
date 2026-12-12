class StringIterator {
    private let chars: [Character]
    private var index = 0
    private var current: Character = " "
    private var remaining = 0

    init(_ compressedString: String) {
        chars = Array(compressedString)
    }

    func next() -> Character {
        if !hasNext() { return " " }
        if remaining == 0 {
            current = chars[index]
            index += 1
            var number = 0
            while index < chars.count, let digit = chars[index].wholeNumberValue {
                number = number * 10 + digit
                index += 1
            }
            remaining = number
        }
        remaining -= 1
        return current
    }

    func hasNext() -> Bool {
        return remaining > 0 || index < chars.count
    }
}
