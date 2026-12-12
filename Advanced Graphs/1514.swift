class Solution {
    func maxProbability(_ n: Int, _ edges: [[Int]], _ succProb: [Double], _ start_node: Int, _ end_node: Int) -> Double {
        var adj = [[(node: Int, prob: Double)]](repeating: [], count: n)
        for (i, e) in edges.enumerated() {
            adj[e[0]].append((e[1], succProb[i]))
            adj[e[1]].append((e[0], succProb[i]))
        }
        var best = [Double](repeating: 0, count: n)
        best[start_node] = 1
        var heap = Heap<(prob: Double, node: Int)> { $0.prob > $1.prob }
        heap.push((1, start_node))
        while let (prob, node) = heap.pop() {
            if node == end_node { return prob }
            if prob < best[node] { continue }
            for (next, p) in adj[node] where prob * p > best[next] {
                best[next] = prob * p
                heap.push((best[next], next))
            }
        }
        return 0
    }
}

struct Heap<T> {
    private var items = [T]()
    private let areSorted: (T, T) -> Bool

    init(_ areSorted: @escaping (T, T) -> Bool) {
        self.areSorted = areSorted
    }

    var count: Int { items.count }
    var isEmpty: Bool { items.isEmpty }
    var top: T? { items.first }

    mutating func push(_ item: T) {
        items.append(item)
        var i = items.count - 1
        while i > 0 {
            let parent = (i - 1) / 2
            if !areSorted(items[i], items[parent]) { break }
            items.swapAt(i, parent)
            i = parent
        }
    }

    @discardableResult
    mutating func pop() -> T? {
        guard !items.isEmpty else { return nil }
        items.swapAt(0, items.count - 1)
        let item = items.removeLast()
        var i = 0
        while true {
            let left = 2 * i + 1
            let right = left + 1
            var best = i
            if left < items.count && areSorted(items[left], items[best]) { best = left }
            if right < items.count && areSorted(items[right], items[best]) { best = right }
            if best == i { break }
            items.swapAt(i, best)
            i = best
        }
        return item
    }
}
