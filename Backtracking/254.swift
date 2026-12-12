class Solution {
    func getFactors(_ n: Int) -> [[Int]] {
        var result = [[Int]]()
        var path = [Int]()
        func dfs(_ num: Int, _ start: Int) {
            var i = start
            while i * i <= num {
                if num % i == 0 {
                    path.append(i)
                    path.append(num / i)
                    result.append(path)
                    path.removeLast()
                    dfs(num / i, i)
                    path.removeLast()
                }
                i += 1
            }
        }
        dfs(n, 2)
        return result
    }
}
