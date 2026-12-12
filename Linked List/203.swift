class Solution {
    func removeElements(_ head: ListNode?, _ val: Int) -> ListNode? {
        let dummy = ListNode()
        dummy.next = head
        var cur = dummy
        while let next = cur.next {
            if next.val == val {
                cur.next = next.next
            } else {
                cur = next
            }
        }
        return dummy.next
    }
}
