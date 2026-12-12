class Solution {
    func addTwoNumbers(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
        var a = [Int]()
        var b = [Int]()
        var p = l1
        while let node = p {
            a.append(node.val)
            p = node.next
        }
        p = l2
        while let node = p {
            b.append(node.val)
            p = node.next
        }
        var head: ListNode? = nil
        var carry = 0
        while !a.isEmpty || !b.isEmpty || carry > 0 {
            let sum = (a.popLast() ?? 0) + (b.popLast() ?? 0) + carry
            carry = sum / 10
            let node = ListNode(sum % 10)
            node.next = head
            head = node
        }
        return head
    }
}
