class AutocompleteSystem {
    private class Node {
        var children = [Character: Node]()
        var counts = [String: Int]()
    }

    private let root = Node()
    private var current: Node?
    private var typed = ""

    init(_ sentences: [String], _ times: [Int]) {
        for (sentence, time) in zip(sentences, times) {
            add(sentence, time)
        }
        current = root
    }

    func input(_ c: Character) -> [String] {
        if c == "#" {
            add(typed, 1)
            typed = ""
            current = root
            return []
        }
        typed.append(c)
        current = current?.children[c]
        guard let node = current else { return [] }
        let ranked = node.counts.sorted {
            $0.value != $1.value ? $0.value > $1.value : $0.key < $1.key
        }
        return ranked.prefix(3).map { $0.key }
    }

    private func add(_ sentence: String, _ time: Int) {
        var node = root
        for c in sentence {
            if node.children[c] == nil { node.children[c] = Node() }
            node = node.children[c]!
            node.counts[sentence, default: 0] += time
        }
    }
}
