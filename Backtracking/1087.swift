class Solution {
    func expand(_ s: String) -> [String] {
        var groups = [[Character]]()
        let a = Array(s)
        var i = 0
        while i < a.count {
            if a[i] == "{" {
                var j = i + 1
                var group = [Character]()
                while a[j] != "}" {
                    if a[j] != "," { group.append(a[j]) }
                    j += 1
                }
                groups.append(group.sorted())
                i = j + 1
            } else {
                groups.append([a[i]])
                i += 1
            }
        }
        var result = [String]()
        var current = [Character]()
        func dfs(_ index: Int) {
            if index == groups.count {
                result.append(String(current))
                return
            }
            for c in groups[index] {
                current.append(c)
                dfs(index + 1)
                current.removeLast()
            }
        }
        dfs(0)
        return result
    }
}
