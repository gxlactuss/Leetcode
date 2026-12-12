class Solution {
    func missingNumber(_ arr: [Int]) -> Int {
        let n = arr.count
        let diff = (arr[n - 1] - arr[0]) / n
        if diff == 0 { return arr[0] }
        var lo = 0
        var hi = n - 1
        while lo < hi {
            let mid = (lo + hi) / 2
            if arr[mid] == arr[0] + mid * diff {
                lo = mid + 1
            } else {
                hi = mid
            }
        }
        return arr[0] + lo * diff
    }
}
