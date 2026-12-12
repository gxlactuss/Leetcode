class Solution {
    func depthSumInverse(_ nestedList: [NestedInteger]) -> Int {
        var level = nestedList
        var unweighted = 0
        var total = 0
        while !level.isEmpty {
            var next = [NestedInteger]()
            for item in level {
                if item.isInteger() {
                    unweighted += item.getInteger()
                } else {
                    next.append(contentsOf: item.getList())
                }
            }
            total += unweighted
            level = next
        }
        return total
    }
}
