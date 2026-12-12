class Solution {
    func isPalindrome(_ head: ListNode?) -> Bool {
        var slow = head, fast = head
        while fast != nil && fast?.next != nil {
            slow = slow?.next
            fast = fast?.next?.next
        }
        var prev: ListNode? = nil
        while let node = slow {
            let next = node.next
            node.next = prev
            prev = node
            slow = next
        }
        var left = head, right = prev
        while let r = right {
            if left!.val != r.val { return false }
            left = left?.next
            right = r.next
        }
        return true
    }
}
