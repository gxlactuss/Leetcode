class Solution {
    func deleteNodes(_ head: ListNode?, _ m: Int, _ n: Int) -> ListNode? {
        var cur = head
        while cur != nil {
            var i = 1
            while i < m, cur != nil {
                cur = cur?.next
                i += 1
            }
            if cur == nil { break }
            var skip = cur?.next
            var j = 0
            while j < n, skip != nil {
                skip = skip?.next
                j += 1
            }
            cur?.next = skip
            cur = skip
        }
        return head
    }
}
