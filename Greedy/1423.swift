class Solution {
    func maxScore(_ cardPoints: [Int], _ k: Int) -> Int {
        var sum = cardPoints.prefix(k).reduce(0, +)
        var best = sum
        for i in 1...k {
            sum += cardPoints[cardPoints.count - i] - cardPoints[k - i]
            best = max(best, sum)
        }
        return best
    }
}
