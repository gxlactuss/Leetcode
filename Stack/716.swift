class MaxStack {
    private var stack = [(id: Int, val: Int)]()
    private var heap = [(id: Int, val: Int)]()
    private var removed = Set<Int>()
    private var counter = 0

    init() {}

    func push(_ x: Int) {
        let item = (id: counter, val: x)
        counter += 1
        stack.append(item)
        heap.append(item)
        siftUp(heap.count - 1)
    }

    func pop() -> Int {
        cleanStack()
        let item = stack.removeLast()
        removed.insert(item.id)
        return item.val
    }

    func top() -> Int {
        cleanStack()
        return stack[stack.count - 1].val
    }

    func peekMax() -> Int {
        cleanHeap()
        return heap[0].val
    }

    func popMax() -> Int {
        cleanHeap()
        let item = removeTop()
        removed.insert(item.id)
        return item.val
    }

    private func cleanStack() {
        while let last = stack.last, removed.contains(last.id) {
            stack.removeLast()
            removed.remove(last.id)
        }
    }

    private func cleanHeap() {
        while removed.contains(heap[0].id) {
            _ = removeTop()
        }
    }

    private func higher(_ a: (id: Int, val: Int), _ b: (id: Int, val: Int)) -> Bool {
        a.val != b.val ? a.val > b.val : a.id > b.id
    }

    private func removeTop() -> (id: Int, val: Int) {
        let top = heap[0]
        let last = heap.removeLast()
        if !heap.isEmpty {
            heap[0] = last
            siftDown(0)
        }
        return top
    }

    private func siftUp(_ index: Int) {
        var i = index
        while i > 0 {
            let p = (i - 1) / 2
            if higher(heap[i], heap[p]) {
                heap.swapAt(i, p)
                i = p
            } else {
                break
            }
        }
    }

    private func siftDown(_ index: Int) {
        var i = index
        while true {
            var best = i
            let l = 2 * i + 1
            let r = 2 * i + 2
            if l < heap.count && higher(heap[l], heap[best]) { best = l }
            if r < heap.count && higher(heap[r], heap[best]) { best = r }
            if best == i { break }
            heap.swapAt(i, best)
            i = best
        }
    }
}
