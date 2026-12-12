class Solution {
    func isPathCrossing(_ path: String) -> Bool {
        var x = 0
        var y = 0
        var seen: Set<[Int]> = [[0, 0]]
        for ch in path {
            switch ch {
            case "N": y += 1
            case "S": y -= 1
            case "E": x += 1
            default: x -= 1
            }
            if !seen.insert([x, y]).inserted { return true }
        }
        return false
    }
}
