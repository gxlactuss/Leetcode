class Solution {
    func depthSum(_ nestedList: [NestedInteger]) -> Int {
        func dfs(_ list: [NestedInteger], _ depth: Int) -> Int {
            var total = 0
            for item in list {
                if item.isInteger() {
                    total += item.getInteger() * depth
                } else {
                    total += dfs(item.getList(), depth + 1)
                }
            }
            return total
        }
        return dfs(nestedList, 1)
    }
}
