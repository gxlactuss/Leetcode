class Solution {
    func timeTaken(_ arrival: [Int], _ state: [Int]) -> [Int] {
        let n = arrival.count
        var result = [Int](repeating: 0, count: n)
        var enter = [Int]()
        var exit = [Int]()
        var eIdx = 0
        var xIdx = 0
        var next = 0
        var t = 0
        var prev = 1
        var done = 0
        while done < n {
            while next < n && arrival[next] <= t {
                if state[next] == 0 { enter.append(next) } else { exit.append(next) }
                next += 1
            }
            let hasEnter = eIdx < enter.count
            let hasExit = xIdx < exit.count
            if !hasEnter && !hasExit {
                t = arrival[next]
                prev = 1
                continue
            }
            let useEnter: Bool
            if hasEnter && hasExit {
                useEnter = prev == 0
            } else {
                useEnter = hasEnter
            }
            if useEnter {
                result[enter[eIdx]] = t
                eIdx += 1
                prev = 0
            } else {
                result[exit[xIdx]] = t
                xIdx += 1
                prev = 1
            }
            done += 1
            t += 1
        }
        return result
    }
}
