class Solution {
    func possiblyEquals(_ s1: String, _ s2: String) -> Bool {
        let a = Array(s1)
        let b = Array(s2)
        let n = a.count
        let m = b.count
        var failed = Set<Int>()

        func digitSums(_ arr: [Character], _ start: Int) -> [(end: Int, len: Int)] {
            var res: [(Int, Int)] = []
            var end = start
            while end < arr.count && arr[end].isNumber {
                end += 1
            }
            let count = end - start
            if count == 1 {
                let d1 = Int(String(arr[start]))!
                res.append((end, d1))
            } else if count == 2 {
                let d1 = Int(String(arr[start]))!
                let d2 = Int(String(arr[start + 1]))!
                res.append((end, d1 * 10 + d2))
                res.append((end, d1 + d2))
            } else if count == 3 {
                let d1 = Int(String(arr[start]))!
                let d2 = Int(String(arr[start + 1]))!
                let d3 = Int(String(arr[start + 2]))!
                res.append((end, d1 * 100 + d2 * 10 + d3))
                res.append((end, d1 * 10 + d2 + d3))
                res.append((end, d1 + d2 * 10 + d3))
                res.append((end, d1 + d2 + d3))
            }
            return res
        }

        func dfs(_ i: Int, _ j: Int, _ diff: Int) -> Bool {
            if i == n && j == m {
                return diff == 0
            }
            let key = (i * (m + 1) + j) * 2000 + (diff + 1000)
            if failed.contains(key) {
                return false
            }

            if diff == 0 {
                if i < n && a[i].isNumber {
                    for (ni, val) in digitSums(a, i) {
                        if dfs(ni, j, val) { return true }
                    }
                } else if j < m && b[j].isNumber {
                    for (nj, val) in digitSums(b, j) {
                        if dfs(i, nj, -val) { return true }
                    }
                } else if i < n && j < m && a[i] == b[j] {
                    if dfs(i + 1, j + 1, 0) { return true }
                }
            } else if diff > 0 {
                if j < m {
                    if b[j].isNumber {
                        for (nj, val) in digitSums(b, j) {
                            if dfs(i, nj, diff - val) { return true }
                        }
                    } else {
                        if dfs(i, j + 1, diff - 1) { return true }
                    }
                }
            } else {
                if i < n {
                    if a[i].isNumber {
                        for (ni, val) in digitSums(a, i) {
                            if dfs(ni, j, diff + val) { return true }
                        }
                    } else {
                        if dfs(i + 1, j, diff + 1) { return true }
                    }
                }
            }

            failed.insert(key)
            return false
        }

        return dfs(0, 0, 0)
    }
}
