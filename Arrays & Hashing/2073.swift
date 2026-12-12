class Solution {
    func timeRequiredToBuy(_ tickets: [Int], _ k: Int) -> Int {
        var time = 0
        for (i, t) in tickets.enumerated() {
            time += min(t, i <= k ? tickets[k] : tickets[k] - 1)
        }
        return time
    }
}
