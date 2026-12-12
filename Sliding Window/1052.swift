class Solution {
    func maxSatisfied(_ customers: [Int], _ grumpy: [Int], _ minutes: Int) -> Int {
        var base = 0, extra = 0, bestExtra = 0
        for i in 0..<customers.count {
            if grumpy[i] == 0 { base += customers[i] } else { extra += customers[i] }
            if i >= minutes && grumpy[i - minutes] == 1 { extra -= customers[i - minutes] }
            bestExtra = max(bestExtra, extra)
        }
        return base + bestExtra
    }
}
