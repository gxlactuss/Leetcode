class Solution {
    func deleteDuplicatesUnsorted(_ head: ListNode?) -> ListNode? {
        var counts = [Int: Int]()
        var node = head
        while let current = node {
            counts[current.val, default: 0] += 1
            node = current.next
        }
        let dummy = ListNode(0)
        dummy.next = head
        var prev = dummy
        node = head
        while let current = node {
            if counts[current.val]! > 1 {
                prev.next = current.next
            } else {
                prev = current
            }
            node = current.next
        }
        return dummy.next
    }
}
