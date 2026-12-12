class Solution {
    func minimizeMax(_ nums: [Int], _ p: Int) -> Int {
        if p == 0 { return 0 }
        let a = nums.sorted()
        var lo = 0
        var hi = a[a.count - 1] - a[0]
        while lo < hi {
            let mid = (lo + hi) / 2
            var pairs = 0
            var i = 1
            while i < a.count {
                if a[i] - a[i - 1] <= mid {
                    pairs += 1
                    i += 2
                } else {
                    i += 1
                }
            }
            if pairs >= p { hi = mid } else { lo = mid + 1 }
        }
        return lo
    }
}
