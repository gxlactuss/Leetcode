class Solution {
    func pairSum(_ head: ListNode?) -> Int {
        var values = [Int]()
        var cur = head
        while let node = cur {
            values.append(node.val)
            cur = node.next
        }
        var best = 0
        let n = values.count
        for i in 0..<n / 2 {
            best = max(best, values[i] + values[n - 1 - i])
        }
        return best
    }
}
