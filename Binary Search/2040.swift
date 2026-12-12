class Solution {
    func kthSmallestProduct(_ nums1: [Int], _ nums2: [Int], _ k: Int) -> Int {
        let n2 = nums2.count

        func countLessEqual(_ value: Int) -> Int {
            var total = 0
            for a in nums1 {
                if a == 0 {
                    if value >= 0 { total += n2 }
                } else if a > 0 {
                    var q = value / a
                    if value % a != 0 && value < 0 { q -= 1 }
                    total += upperBound(q)
                } else {
                    var q = value / a
                    if value % a != 0 && value < 0 { q += 1 }
                    total += n2 - lowerBound(q)
                }
            }
            return total
        }

        func upperBound(_ x: Int) -> Int {
            var low = 0
            var high = n2
            while low < high {
                let mid = (low + high) / 2
                if nums2[mid] <= x {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            return low
        }

        func lowerBound(_ x: Int) -> Int {
            var low = 0
            var high = n2
            while low < high {
                let mid = (low + high) / 2
                if nums2[mid] < x {
                    low = mid + 1
                } else {
                    high = mid
                }
            }
            return low
        }

        var low = -10_000_000_000
        var high = 10_000_000_000
        while low < high {
            let mid = low + (high - low) >> 1
            if countLessEqual(mid) >= k {
                high = mid
            } else {
                low = mid + 1
            }
        }
        return low
    }
}
