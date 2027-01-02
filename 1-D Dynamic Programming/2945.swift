class Solution {
    func findMaximumLength(_ nums: [Int]) -> Int {
        let n = nums.count
        var prefix = [Int](repeating: 0, count: n + 1)
        var pieces = [Int](repeating: 0, count: n + 1)
        var needed = [Int](repeating: 0, count: n + 1)
        var queue = [0]
        var front = 0
        for i in 1...n {
            prefix[i] = prefix[i - 1] + nums[i - 1]
            while front + 1 < queue.count && needed[queue[front + 1]] <= prefix[i] {
                front += 1
            }
            let cut = queue[front]
            pieces[i] = pieces[cut] + 1
            needed[i] = prefix[i] + prefix[i] - prefix[cut]
            while needed[queue[queue.count - 1]] >= needed[i] {
                queue.removeLast()
            }
            queue.append(i)
        }
        return pieces[n]
    }
}
