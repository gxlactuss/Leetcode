class Solution {
    private var prefix = [Int]()

    init(_ w: [Int]) {
        var sum = 0
        for weight in w {
            sum += weight
            prefix.append(sum)
        }
    }

    func pickIndex() -> Int {
        let target = Int.random(in: 1...prefix[prefix.count - 1])
        var low = 0
        var high = prefix.count - 1
        while low < high {
            let mid = (low + high) / 2
            if prefix[mid] >= target {
                high = mid
            } else {
                low = mid + 1
            }
        }
        return low
    }
}
