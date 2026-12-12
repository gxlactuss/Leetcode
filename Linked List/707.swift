class MyLinkedList {
    private class Node {
        var val: Int
        var next: Node?
        init(_ val: Int) { self.val = val }
    }

    private let dummy = Node(0)
    private var size = 0

    init() {}

    func get(_ index: Int) -> Int {
        if index < 0 || index >= size { return -1 }
        var cur = dummy.next
        for _ in 0..<index { cur = cur?.next }
        return cur!.val
    }

    func addAtHead(_ val: Int) {
        addAtIndex(0, val)
    }

    func addAtTail(_ val: Int) {
        addAtIndex(size, val)
    }

    func addAtIndex(_ index: Int, _ val: Int) {
        if index < 0 || index > size { return }
        var prev = dummy
        for _ in 0..<index { prev = prev.next! }
        let node = Node(val)
        node.next = prev.next
        prev.next = node
        size += 1
    }

    func deleteAtIndex(_ index: Int) {
        if index < 0 || index >= size { return }
        var prev = dummy
        for _ in 0..<index { prev = prev.next! }
        prev.next = prev.next?.next
        size -= 1
    }
}
