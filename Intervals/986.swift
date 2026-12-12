class Solution {
    func intervalIntersection(_ firstList: [[Int]], _ secondList: [[Int]]) -> [[Int]] {
        var i = 0
        var j = 0
        var result = [[Int]]()
        while i < firstList.count && j < secondList.count {
            let lo = max(firstList[i][0], secondList[j][0])
            let hi = min(firstList[i][1], secondList[j][1])
            if lo <= hi { result.append([lo, hi]) }
            if firstList[i][1] < secondList[j][1] {
                i += 1
            } else {
                j += 1
            }
        }
        return result
    }
}
