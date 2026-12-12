class Solution {
    func totalFruit(_ fruits: [Int]) -> Int {
        var count = [Int: Int]()
        var left = 0, best = 0
        for right in 0..<fruits.count {
            count[fruits[right], default: 0] += 1
            while count.count > 2 {
                count[fruits[left]]! -= 1
                if count[fruits[left]]! == 0 { count[fruits[left]] = nil }
                left += 1
            }
            best = max(best, right - left + 1)
        }
        return best
    }
}
