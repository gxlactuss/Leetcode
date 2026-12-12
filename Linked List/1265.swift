class Solution {
    func printLinkedListInReverse(_ head: ImmutableListNode?) {
        var stack = [ImmutableListNode]()
        var cur = head
        while let node = cur {
            stack.append(node)
            cur = node.getNext()
        }
        while let node = stack.popLast() {
            node.printValue()
        }
    }
}
