class Solution {
    func rotateRight(_ head: ListNode?, _ k: Int) -> ListNode? {
        guard let head = head, head.next != nil, k > 0 else { return head }
        var length = 1
        var tail = head
        while let next = tail.next {
            tail = next
            length += 1
        }
        let steps = length - k % length
        if steps == length { return head }
        var cur = head
        for _ in 1..<steps {
            cur = cur.next!
        }
        let newHead = cur.next
        cur.next = nil
        tail.next = head
        return newHead
    }
}
