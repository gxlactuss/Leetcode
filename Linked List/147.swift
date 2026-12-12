class Solution {
    func insertionSortList(_ head: ListNode?) -> ListNode? {
        let dummy = ListNode()
        var cur = head
        var last: ListNode? = nil
        while let node = cur {
            let next = node.next
            if let l = last, l.val <= node.val {
                node.next = l.next
                l.next = node
                last = node
            } else {
                var prev = dummy
                while let n = prev.next, n.val < node.val {
                    prev = n
                }
                node.next = prev.next
                prev.next = node
                if node.next == nil { last = node }
            }
            cur = next
        }
        return dummy.next
    }
}
