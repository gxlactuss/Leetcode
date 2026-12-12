class Solution {
    func plusOne(_ head: ListNode?) -> ListNode? {
        let dummy = ListNode(0)
        dummy.next = head
        var notNine: ListNode = dummy
        var cur = head
        while let node = cur {
            if node.val != 9 { notNine = node }
            cur = node.next
        }
        notNine.val += 1
        var p = notNine.next
        while let node = p {
            node.val = 0
            p = node.next
        }
        return dummy.val == 0 ? dummy.next : dummy
    }
}
