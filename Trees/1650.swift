class Solution {
    func lowestCommonAncestor(_ p: Node?, _ q: Node?) -> Node? {
        var a = p
        var b = q
        while a !== b {
            a = a == nil ? q : a?.parent
            b = b == nil ? p : b?.parent
        }
        return a
    }
}
