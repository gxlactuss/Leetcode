class Solution {
    func minLights(_ lights: [Int]) -> Int {
        let n = lights.count
        var change = Array(repeating: 0, count: n + 1)
        for (i, v) in lights.enumerated() where v > 0 {
            change[max(0, i - v)] += 1
            change[min(n - 1, i + v) + 1] -= 1
        }

        var covering = 0
        var nextDark = 0
        var added = 0
        for i in 0..<n {
            covering += change[i]
            if covering == 0 && i >= nextDark {
                added += 1
                nextDark = i + 3
            }
        }
        return added
    }
}
