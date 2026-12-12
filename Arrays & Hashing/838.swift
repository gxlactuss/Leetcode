class Solution {
    func pushDominoes(_ dominoes: String) -> String {
        let chars = Array(dominoes)
        let n = chars.count
        var forces = [Int](repeating: 0, count: n)
        var force = 0
        for i in 0..<n {
            if chars[i] == "R" {
                force = n
            } else if chars[i] == "L" {
                force = 0
            } else {
                force = max(force - 1, 0)
            }
            forces[i] += force
        }
        force = 0
        for i in stride(from: n - 1, through: 0, by: -1) {
            if chars[i] == "L" {
                force = n
            } else if chars[i] == "R" {
                force = 0
            } else {
                force = max(force - 1, 0)
            }
            forces[i] -= force
        }
        return String(forces.map { $0 > 0 ? "R" : ($0 < 0 ? "L" : ".") })
    }
}
