class Solution {
    func putMarbles(_ weights: [Int], _ k: Int) -> Int {
        if weights.count <= 1 || k == 1 {
            return 0
        }
        var pairs = [Int]()
        for i in 0..<(weights.count - 1) {
            pairs.append(weights[i] + weights[i + 1])
        }
        pairs.sort()
        var result = 0
        for i in 0..<(k - 1) {
            result += pairs[pairs.count - 1 - i] - pairs[i]
        }
        return result
    }
}
