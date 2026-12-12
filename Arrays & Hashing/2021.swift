class Solution {
    func brightestPosition(_ lights: [[Int]]) -> Int {
        var events = [Int: Int]()
        for light in lights {
            events[light[0] - light[1], default: 0] += 1
            events[light[0] + light[1] + 1, default: 0] -= 1
        }
        var current = 0
        var best = Int.min
        var position = 0
        for key in events.keys.sorted() {
            current += events[key]!
            if current > best {
                best = current
                position = key
            }
        }
        return position
    }
}
