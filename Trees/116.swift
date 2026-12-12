class Solution {
    func connect(_ root: Node?) -> Node? {
        var leftmost = root
        while let start = leftmost, start.left != nil {
            var node: Node? = start
            while let current = node {
                current.left?.next = current.right
                if let next = current.next {
                    current.right?.next = next.left
                }
                node = current.next
            }
            leftmost = start.left
        }
        return root
    }
}
