class Solution {
    func removeInterval(_ intervals: [[Int]], _ toBeRemoved: [Int]) -> [[Int]] {
        var result = [[Int]]()
        let s = toBeRemoved[0]
        let e = toBeRemoved[1]
        for interval in intervals {
            let a = interval[0]
            let b = interval[1]
            if b <= s || a >= e {
                result.append(interval)
            } else {
                if a < s { result.append([a, s]) }
                if b > e { result.append([e, b]) }
            }
        }
        return result
    }
}
