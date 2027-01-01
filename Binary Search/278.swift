class Solution: VersionControl {
    func firstBadVersion(_ n: Int) -> Int {
        var l = 1
        var r = n
        while l < r {
            let mid = l + (r - l) / 2
            if isBadVersion(mid) {
                r = mid
            } else {
                l = mid + 1
            }
        }
        return l
    }
}
