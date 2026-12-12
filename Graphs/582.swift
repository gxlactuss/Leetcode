class Solution {
    func killProcess(_ pid: [Int], _ ppid: [Int], _ kill: Int) -> [Int] {
        var children = [Int: [Int]]()
        for i in 0..<pid.count {
            children[ppid[i], default: []].append(pid[i])
        }
        var result = [Int]()
        var stack = [kill]
        while let p = stack.popLast() {
            result.append(p)
            stack.append(contentsOf: children[p] ?? [])
        }
        return result
    }
}
