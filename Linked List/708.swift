class Solution {
    func insert(_ head: Node?, _ insertVal: Int) -> Node? {
        guard let head = head else {
            let node = Node(insertVal)
            node.next = node
            return node
        }
        var current = head
        while true {
            let next = current.next!
            let inOrder = current.val <= insertVal && insertVal <= next.val
            let atBreak = current.val > next.val && (insertVal >= current.val || insertVal <= next.val)
            if inOrder || atBreak || next === head {
                let node = Node(insertVal)
                node.next = next
                current.next = node
                return head
            }
            current = next
        }
    }
}
