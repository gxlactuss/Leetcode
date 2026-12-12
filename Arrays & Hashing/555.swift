class Solution {
    func splitLoopedString(_ strs: [String]) -> String {
        let normalized = strs.map { s -> [Character] in
            let a = Array(s)
            let r = Array(a.reversed())
            return a.lexicographicallyPrecedes(r) ? r : a
        }
        let n = normalized.count
        var best: [Character] = []
        for i in 0..<n {
            var rest = [Character]()
            for j in 1..<n {
                rest += normalized[(i + j) % n]
            }
            let original = normalized[i]
            for str in [original, Array(original.reversed())] {
                for k in 0..<str.count {
                    let candidate = Array(str[k...]) + rest + Array(str[..<k])
                    if best.isEmpty || best.lexicographicallyPrecedes(candidate) {
                        best = candidate
                    }
                }
            }
        }
        return String(best)
    }
}
