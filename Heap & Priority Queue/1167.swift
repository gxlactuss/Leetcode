class Solution {
    func connectSticks(_ sticks: [Int]) -> Int {
        let sorted = sticks.sorted()
        var merged = [Int]()
        var i = 0
        var j = 0
        var total = 0
        func pop() -> Int {
            if i < sorted.count && (j >= merged.count || sorted[i] <= merged[j]) {
                i += 1
                return sorted[i - 1]
            }
            j += 1
            return merged[j - 1]
        }
        var remaining = sticks.count
        while remaining > 1 {
            let cost = pop() + pop()
            total += cost
            merged.append(cost)
            remaining -= 1
        }
        return total
    }
}
